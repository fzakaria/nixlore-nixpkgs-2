From: "PlumpMath" <PlumpMath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error: nodejs-18.8.0 PermissionError: [Errno 1] Operation not permitted:
Date: Sun, 28 Aug 2022 04:33:33 +0000
Message-ID: <188559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188559
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GC_DONT_GC=1 nix build  ~/flake-home\#darwinConfigurations.`echo $HOSTNAME`.system --show-trace


error: builder for '/nix/store/v32ila714qkp3k4619l8c6275w7s20in-nodejs-18.8.0.drv' failed with exit code 2;
       last 10 log lines:
       >   File "/private/tmp/nix-build-nodejs-18.8.0.drv-0/node-v18.8.0/tools/install.py", line 77, in install
       >     try_copy(path, dst)
       >   File "/private/tmp/nix-build-nodejs-18.8.0.drv-0/node-v18.8.0/tools/install.py", line 67, in try_copy
       >     return shutil.copy2(source_path, target_path)
       >   File "/nix/store/c4i6xn02gfljkh7n84f0qm2nbk3a5bd7-python3-3.10.6/lib/python3.10/shutil.py", line 435, in copy2
       >     copystat(src, dst, follow_symlinks=follow_symlinks)
       >   File "/nix/store/c4i6xn02gfljkh7n84f0qm2nbk3a5bd7-python3-3.10.6/lib/python3.10/shutil.py", line 395, in copystat
       >     lookup("chflags")(dst, st.st_flags, follow_symlinks=follow)
       > PermissionError: [Errno 1] Operation not permitted: '/nix/store/0ws9319m3qpsafm0grigpmh60d2qkby9-nodejs-18.8.0/bin/node'
       > make: *** [Makefile:167: install] Error 1
       For full logs, run 'nix log /nix/store/v32ila714qkp3k4619l8c6275w7s20in-nodejs-18.8.0.drv'.
error: 1 dependencies of derivation '/nix/store/ja70yhxm77sahmrdc7b1a7gxxcagzrc9-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ihs8rnjv6l1xlxxpjcxh56iszyprh64b-darwin-system-22.11.20220828.5184913+darwin4.ef0e7f4.drv' failed to build

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188559
