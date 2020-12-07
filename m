From: "siscia" <siscia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: autogen fail to build outside /nix/store
Date: Mon, 07 Dec 2020 11:51:25 +0000
Message-ID: <106165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106165
X-GitHub-Login: siscia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Autogen fail to build outside nix path

```
$ nix-env -i autogen
...
Patching '/cvmfs/packages.redbeardlab.com/nix/store/psvm50hlmb7gprgy3ipadz1hi59nhvxc-autogen-5.18.16-dev/lib/pkgconfig/autoopts.pc' includedir to output /cvmfs/packages.redbeardlab.com/nix/store/psvm50hlm
b7gprgy3ipadz1hi59nhvxc-autogen-5.18.16-dev                                                                                                                                                                 
shrinking RPATHs of ELF executables and libraries in /cvmfs/packages.redbeardlab.com/nix/store/mqv6dqyacvmvp9jkfx4aynzas139ckiz-autogen-5.18.16-bin                                                         
shrinking /cvmfs/packages.redbeardlab.com/nix/store/mqv6dqyacvmvp9jkfx4aynzas139ckiz-autogen-5.18.16-bin/bin/getdefs                                                                                        
shrinking /cvmfs/packages.redbeardlab.com/nix/store/mqv6dqyacvmvp9jkfx4aynzas139ckiz-autogen-5.18.16-bin/bin/autogen                                                                                        
shrinking /cvmfs/packages.redbeardlab.com/nix/store/mqv6dqyacvmvp9jkfx4aynzas139ckiz-autogen-5.18.16-bin/bin/columns                                                                                        
shrinking /cvmfs/packages.redbeardlab.com/nix/store/mqv6dqyacvmvp9jkfx4aynzas139ckiz-autogen-5.18.16-bin/bin/xml2ag                                                                                         
strip is /cvmfs/packages.redbeardlab.com/nix/store/xvpr5zwjghs68zyysd9b3maz0bqpxm0r-binutils-2.31.1/bin/strip                                                                                               
stripping (with command strip and flags -S) in /cvmfs/packages.redbeardlab.com/nix/store/mqv6dqyacvmvp9jkfx4aynzas139ckiz-autogen-5.18.16-bin/bin                                                           
patching script interpreter paths in /cvmfs/packages.redbeardlab.com/nix/store/mqv6dqyacvmvp9jkfx4aynzas139ckiz-autogen-5.18.16-bin                                                                         
checking for references to /tmp/nix-build-autogen-5.18.16.drv-0/ in /cvmfs/packages.redbeardlab.com/nix/store/mqv6dqyacvmvp9jkfx4aynzas139ckiz-autogen-5.18.16-bin...                                       
RPATH of binary /cvmfs/packages.redbeardlab.com/nix/store/mqv6dqyacvmvp9jkfx4aynzas139ckiz-autogen-5.18.16-bin/bin/getdefs contains a forbidden reference to /tmp/nix-build-autogen-5.18.16.drv-0/          
builder for '/cvmfs/packages.redbeardlab.com/nix/store/z9gn53dfd5xl6ixh2x8iafj46gjzmsr4-autogen-5.18.16.drv' failed with exit code 1                                                                        
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106165
