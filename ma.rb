def poisson(lamb, x)
  (lamb**x)*(Math::E ** -lamb) / Math.gamma(x+1)
end

def variance(arr)
  n = arr.length
  1/n*(arr.map{|x| x*x}.sum) - (1/n * arr.sum)**2
end

def combination(n, x)
  Math.gamma(n+1)/(Math.gamma(x+1)*Math.gamma(n-x+1))
end

def binomial(n, p)
  lambda {|x| combination(n, x)*(p)**x*(1-p)**(n-x)}
end
