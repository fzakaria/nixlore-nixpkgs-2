From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.iproute 1.7.12 fails to pass the tests
Date: Thu, 11 May 2023 03:56:20 +0000
Message-ID: <231216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231216
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
iproute 1.7.12 fails to pass the tests therefore fails to build.

### Steps To Reproduce
nix log /nix/store/37rr8gncqrzr7ly83624904zc09616pn-iproute-1.7.12.drv
```
                                                                                                                                                                                     
      +++ OK, passed 100 tests.                                                                                                                                                                                                                
    can read even if unnecessary spaces exist [✔]                                                                                                                                                                                              
    does not read overflow IPv4 octets [✔]                                                                                                                                                                                                     
    can read even if unnecessary spaces exist [✔]                                                                                                                                                                                              
    does not read overflow mask lengths [✔]                                                                                                                                                                                                    
RouteTable                                                                                                                                                                                                                                     
  fromList                                                                                                                                                                                                                                     
    creates the same tree for random input and ordered input [✔]                                                                                                                                                                               
      +++ OK, passed 100 tests.                                                                                                                                                                                                                
    creates the same tree for random input and ordered input [✔]                                                                                                                                                                               
      +++ OK, passed 100 tests.                                                                                                                                                                                                                
    stores input in the incremental order [✔]                                                                                                                                                                                                  
      +++ OK, passed 100 tests.                                                                                                                                                                                                                
    stores input in the incremental order [✔]                                                                                                                                                                                                  
      +++ OK, passed 100 tests.                                                                                                                                                                                                                
  toList                                                                                                                                                                                                                                       
    expands as sorted [✔]                                                                                                                                                                                                                      
      +++ OK, passed 100 tests.                                                                                                                                                                                                                
    expands as sorted [✔]                                                                                                                                                                                                                      
      +++ OK, passed 100 tests.                                                                                                                                                                                                                
  folds                                                                                                                                                                                                                                        
    foldl [✔]                                                                                                                                                                                                                                  
      +++ OK, passed 100 tests; 15 discarded.                                                                                                                                                                                                  
    foldr [✔]                                                                                                                                                                                                                                  
      +++ OK, passed 100 tests; 15 discarded.                                                                                                                                                                                                  
  monoid                                                                                                                                                                                                                                       
    monoid instance [✔]                                                                                                                                                                                                                        
      +++ OK, passed 100 tests; 20 discarded.                                                                                                                                                                                                  
                                                                                                                                                                                                                                               
Finished in 0.0743 seconds                                                                                                                                                                                                                     
19 examples, 0 failures                                                                                                                                                                                                                        
Test suite spec: PASS                                                                                                                                                                                                                          
Test suite logged to: dist/test/iproute-1.7.12-spec.log                                                                                                                                                                                        
Test suite doctest: RUNNING...                                                                                                                                                                                                                 
ghc: mmap 4096 bytes at (nil): Cannot allocate memory                                                                                                                                                                                          
ghc: Try specifying an address with +RTS -xm<addr> -RTS                                                                                                                                                                                        
doctest: fd:15: hGetLine: end of file                                                                                                                                                                                                          
Test suite doctest: FAIL                                                                                                                                                                                                                       
Test suite logged to: dist/test/iproute-1.7.12-doctest.log                                                                                                                                                                                     
1 of 2 test suites (1 of 2 test cases) passed.               
```
thnx,
evrim.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/231216
