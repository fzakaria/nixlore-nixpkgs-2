From: "hhoeflin" <hhoeflin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Conda is out of date
Date: Mon, 25 Apr 2022 03:35:22 +0000
Message-ID: <119832.c1108038401@nixpkgs.nixlore.dev>
In-Reply-To: <119832@nixpkgs.nixlore.dev>
References: <119832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119832#issuecomment-1108038401
X-GitHub-Login: hhoeflin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bhipple Just to make sure - could you please check that you actually have the right version installed now? 

You had:
```
conda-shell-chrootenv:bhipple@brh-x1cg6:~/src/nixpkgs$ conda-install
PREFIX=/home/bhipple/.conda
installing: python-3.7.3-h0371630_0 ...
Python 3.7.3
installing: ca-certificates-2019.1.23-0 ...
...
installation finished.

```

However, conda 4.11.0 should install a version 3.9.7 of python. 

I get: 
```
❯ conda-install                                                                                      
PREFIX=/home/hhoeflin/.conda                                                                         
Unpacking payload ...                                                                                
Collecting package metadata (current_repodata.json): done                                            
Solving environment: done                                                                            
                                                                                                     
## Package Plan ##                                                                                   
                                                                                                     
  environment location: /home/hhoeflin/.conda                                                        
                                                                                                     
  added / updated specs:                                                                             
    - _libgcc_mutex==0.1=main      
 ...                                                                  
    - python==3.9.7=h12debd9_1  
 ...
Preparing transaction: done
Executing transaction: done
installation finished.

↕️  3 nixpkgs on  update_conda took 6s 
❯ conda --version
conda 4.11.0                                                                     
 ```
