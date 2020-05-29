From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: julia_13: The lapackProvider couldn't link liblapack.so
Date: Fri, 29 May 2020 08:40:39 +0000
Message-ID: <89155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89155
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
the error caused by https://github.com/NixOS/nixpkgs/commit/43873351ffed36b52170571839e26b57c9f15920#diff-036410e9211b4336186fc613f7200b12R24424

error output
```
ln -sf /nix/store/w14gvb104fsxqn20aqx7bigvwygfkd39-pcre2-10.34/lib/libpcre2-8.so.0 /build/source/usr/lib/julia/libpcre2-8.so             
ln -sf /nix/store/p7jsg6hs9hqqsxxzp5862gxivadsk8z1-openlibm-0.7.0/lib/libopenlibm.so.3 /build/source/usr/lib/julia/libopenlibm.so        
make[1]: *** [Makefile:187: /build/source/usr/lib/julia/liblapack.so] Error 1                                                            
make[1]: *** Waiting for unfinished jobs....                                                                                             
ln -sf /nix/store/nf0qb57dirbrjz1p68m6906n8kbw1l51-blas-3/lib/libblas.so.3 /build/source/usr/lib/julia/libblas.so                        
    PERL base/build_h.jl.phony                                                                                                           
ln -sf /nix/store/3hkj53lkmaz332zv7kcap0rlr5g6vich-gmp-6.2.0/lib/libgmp.so.10 /build/source/usr/lib/julia/libgmp.so                      
make: *** [Makefile:66: julia-base] Error 2                                                                                              
make: *** Waiting for unfinished jobs....           
```


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: pkgs.julia_13
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89155
