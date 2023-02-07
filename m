From: "notaLonelyDay" <notaLonelyDay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MySQL Workbench does not build
Date: Tue, 07 Feb 2023 16:23:01 +0000
Message-ID: <202872.c1421051807@nixpkgs.nixlore.dev>
In-Reply-To: <202872@nixpkgs.nixlore.dev>
References: <202872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202872#issuecomment-1421051807
X-GitHub-Login: notaLonelyDay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem
```bash
[ 94%] Building CXX object ogr/ogrsf_frmts/mitab/CMakeFiles/ogr_TAB.dir/mitab_tabseamless.cpp.o
[ 94%] Built target ogr_TAB
[ 94%] Built target ogr_Shape
make[2]: *** No rule to make target '/nix/store/0lrg4y4637va2dl9cmqrn7vsnhb5nzrp-mysql-8.0.32/lib/mysql/libmysqlclient.so', needed by 'libgdal.so.32.3.6.2'.  Stop.
make[1]: *** [CMakeFiles/Makefile2:3589: CMakeFiles/GDAL.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
error: builder for '/nix/store/vy54c3gwk05ji924dw32fg2lznpc5l59-gdal-3.6.2.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/vagx4fbmikqb9kakfr5s82flyp9ij3zc-mysql-workbench-8.0.30.drv' failed to build
error: 1 dependencies of derivation '/nix/store/klc3kjsgpfpqqgrphyrzmkwm69vaxf0i-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mzbzmg5b4c1pzb7iv6jjfhvwi4v9lcxs-mysql-workbench-8.0.30_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ndr29sln7bd1pw2dcp9akghq8m9c3gc4-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3wjdg20hlcw1xvh583gyc2di22fb0ikm-nixos-system-nixos-22.11.2315.13fdd3945d8.drv' failed to build
```
