From: "jnvrs" <jnvrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mysql80
Date: Mon, 17 Apr 2023 16:33:49 +0000
Message-ID: <226673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226673
X-GitHub-Login: jnvrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Just add mysql80 to your System

### Build log
```
467a468
> #include_next <stdint.h>
CMake Error at /build/mysql-8.0.32/cmake/do_abi_check.cmake:121 (MESSAGE):
  ABI check found difference between
  /build/mysql-8.0.32/include/mysql/services.h.pp and
  /build/mysql-8.0.32/build/abi_check.out


make[2]: *** [CMakeFiles/abi_check.dir/build.make:70: CMakeFiles/abi_check] Error 1
make[1]: *** [CMakeFiles/Makefile2:2990: CMakeFiles/abi_check.dir/all] Error 2
```
### Additional context
The build also failed in Hydra
https://hydra.nixos.org/build/215738828

### Notify maintainers
@orivej

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226673
