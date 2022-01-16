From: "alciono" <alciono@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kexi not building on nixos22
Date: Sun, 16 Jan 2022 22:43:17 +0000
Message-ID: <155274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155274
X-GitHub-Login: alciono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
kexi not building

### Steps To Reproduce
Steps to reproduce the behavior:
1. nixos-rebuild switch
2. error message:

\-- Detecting CXX compile features - done
\--

\-- Check for working CXX compiler: /nix/store/npm4g1zsj5yzygf6bq46pbi9fqhxisha-gcc-wrapper-10.3.0/bin/g++ - skipped
\-- Detecting CXX compile features
\-- Detecting CXX compile features - done
\--

CMake Error at CMakeLists.txt:15 (find_package):
  Could not find a configuration file for package "Qt5" that is compatible
  with requested version "5.15.2".
  The following configuration files were considered but not accepted:
    /nix/store/gszycghs77nlqa58fp1ydw2bxpy998ci-qtbase-5.14.2-dev/lib/cmake/Qt5/Qt5Config.cmake, version: 5.14.2
\-- Configuring incomplete, errors occurred!
See also "/build/kconfig-5.89.0/build/CMakeFiles/CMakeOutput.log".
error: builder for '/nix/store/6ryr8drmhk9gx9a3v235mab7sq03c4pa-kconfig-5.89.0.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/kvqw0vp1iy0y0rdlzlh2vr60z2r1cp6s-kexi-3.2.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lblcrnzacn9iblyjp3gkmlkn12r3y8s4-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/m7wzfkm5ksr5vnry306vlp3p3ar854pm-xsession-wrapper.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yppskr5vfswznfsfx16bm975dmz5sfl3-nixos-system-bx26-22.05pre346004.5aaed40d22f.drv' failed to build

### Expected behavior
nixos-rebuild switch without errors

### Notify maintainers
Thomas Tuegel
https://github.com/ttuegel

David Mell zraexy
https://github.com/zraexy

### Metadata
  /nix/store/jaa5l5g36aj1wwlmk9lqhslclmdqms3x-bash-interactive-5.1-p12-dev
copying path '/nix/store/jaa5l5g36aj1wwlmk9lqhslclmdqms3x-bash-interactive-5.1-p12-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.91, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(root): `"nixos-22.05pre346004.5aaed40d22f"`
 - channels(k): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155274
