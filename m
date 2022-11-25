From: "machadofguilherme" <machadofguilherme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MySQL Workbench does not build
Date: Fri, 25 Nov 2022 15:47:43 +0000
Message-ID: <202872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202872
X-GitHub-Login: machadofguilherme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. sudo nix-env -iA nixos.mysql-workbench

### Build log
```
 93%] Building CXX object ogr/ogrsf_frmts/mitab/CMakeFiles/ogr_TAB.dir/mitab_geometry.cpp.o
[ 93%] Building CXX object ogr/ogrsf_frmts/mitab/CMakeFiles/ogr_TAB.dir/mitab_tabseamless.cpp.o
[ 93%] Built target ogr_geojson
[ 93%] Built target ogr_TAB
make[2]: *** No rule to make target '/nix/store/rzinfpv5fmr3iq2rn5mijjwphsx5d9w4-mysql-8.0.31/lib/mysql/libmysqlclient.so', needed by 'libgdal.so.31.0.2'.  Stop.
make[1]: *** [CMakeFiles/Makefile2:3558: CMakeFiles/GDAL.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
error: builder for '/nix/store/nm8xqkyws4vqca3zlbm5jvpj2k7r1bl9-gdal-3.5.2.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/mp301h43dxp9mgdy6m8crv894flxp4pa-mysql-workbench-8.0.30.drv' failed to build
```

### Additional context
The problem occurs in all branches.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.79, NixOS, 22.11 (Raccoon), 22.11beta62.73463c394af`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos````

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202872
