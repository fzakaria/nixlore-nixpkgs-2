From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python310Packages.openmm
Date: Tue, 18 Apr 2023 17:57:16 +0000
Message-ID: <226895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226895
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-build -A python310Packages.openmm`

### Build log

```
building 'openmm._openmm' extension
creating build/temp.linux-x86_64-3.10
creating build/temp.linux-x86_64-3.10/src
creating build/temp.linux-x86_64-3.10/src/swig_doxygen
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/wy0incigsdz3nai26lxmn9ibchnb0qd6-libxcrypt-4.4.33/include -fPIC -DMAJOR_VERSION=8 -DMINOR_VERSION=0 -I/nix/store/gkgi7gxmbc2ifv4785da4xjpp4i9kzin-openmm-8.0.0/include -I/nix/store/khm35qfxp63pvps6hy9lpg80r7p7h5w4-python3.10-numpy-1.24.2/lib/python3.10/site-packages/numpy/core/include -I/nix/store/fdqpyj613dr0v1l1lrzqhzay7sk4xg87-python3-3.10.10/include/python3.10 -c src/swig_doxygen/OpenMMSwig.cxx -o build/temp.linux-x86_64-3.10/src/swig_doxygen/OpenMMSwig.o -std=c++11
gcc: error: src/swig_doxygen/OpenMMSwig.cxx: C++ compiler not installed on this system
error: command '/nix/store/djfv622kgqh4hayagn0l88qwmk75j2rd-gfortran-wrapper-11.3.0/bin/gcc' failed with exit code 1
```

https://hydra.nixos.org/build/214910409/nixlog/6

### Notify maintainers

@sheepforce 

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.106, NixOS, 22.11 (Raccoon), 22.11.20230414.fda0d99`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(matt): `""`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226895
