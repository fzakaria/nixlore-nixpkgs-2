From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixODBC: 2.3.7 -> 2.3.9
Date: Mon, 15 Mar 2021 23:44:42 +0000
Message-ID: <115629.c799835199@nixpkgs.nixlore.dev>
In-Reply-To: <115629@nixpkgs.nixlore.dev>
References: <115629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115629#issuecomment-799835199
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115629` at 0fa61262 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- hhvm
- libsForQt512.kcachegrind
- php73Packages.phpmd
- postgresql11Packages.tds_fdw
- postgresqlPackages.tds_fdw
- toggldesktop
- unixODBCDrivers.mysql

  1 package failed to build (new failures):

- sqsh <https://gist.github.com/c251f6eb9450f7bea4c52d605da9d034>

  138 packages skipped due to time constraints:

- adminer
- ape
- apeClex
- arcanist
- check-mssql-health
- clickhouse
- colmapWithCuda
- cudatoolkit (cudaPackages.cudatoolkit_10 ,cudatoolkit_10 ,cudatoolkit_10_2)
- cudatoolkit_10_0 (cudaPackages.cudatoolkit_10_0)
- cudatoolkit_10_1 (cudaPackages.cudatoolkit_10_1)
- ...

  40 packages built successfully:

- cppdb <https://gist.github.com/7a31fccbfe71445fe264e49670780bc0>
- craftos-pc <https://gist.github.com/45a5f508089229b4f392105a939e53d2>
- freetds <https://gist.github.com/ba2094044d1b99039582d0828e90ccd9>
- perl530Packages.DBDOracle <https://gist.github.com/1b28d08971c4a8e3fbe7eefd776f42be>
- perl530Packages.DBDsybase <https://gist.github.com/8dd7d83021d650444000662fe08f59d8>
- perl532Packages.DBDOracle <https://gist.github.com/b1a46dbdf35b9384da43e9689f9c77ec>
- perl532Packages.DBDsybase <https://gist.github.com/537c8aaf85f09991de1e684b69bdd8e6>
- php73Extensions.oci8 <https://gist.github.com/739469fe7d5f9bde7616215c426e1f0c>
- php73Extensions.pdo_dblib <https://gist.github.com/a6d6a865a0d869618c35af9fd15ef340>
- php73Extensions.pdo_oci <https://gist.github.com/ca05c5013b43886569dcb603aa72723c>
- php73Extensions.pdo_odbc <https://gist.github.com/8eed0f456ecf59572839ac051225dfb4>
- php73Extensions.pdo_sqlsrv <https://gist.github.com/430fb1f2a3382eb7d024475190f52934>
- php73Extensions.sqlsrv <https://gist.github.com/4150b29e4537339286b449ee66e830d5>
- php74Extensions.oci8 <https://gist.github.com/befa0b4bde27a39733cea54a7473a226>
- php74Extensions.pdo_dblib <https://gist.github.com/3b5a374d5b06ce3eeb75b02a99f508b5>
- php74Extensions.pdo_oci <https://gist.github.com/0c0167155a6b2482ee40cb08239fe595>
- php74Extensions.pdo_odbc <https://gist.github.com/79c0b9b7476d56290af14d5983091f61>
- php74Extensions.pdo_sqlsrv <https://gist.github.com/8764f16e1e2526bfe3557ae987537c32>
- php74Extensions.sqlsrv <https://gist.github.com/13b42aececd1df59e558265c1b8322bf>
- php80Extensions.oci8 <https://gist.github.com/0c8a3b18f43033828114cfe210e55c4b>
- php80Extensions.pdo_dblib <https://gist.github.com/e3ffa37c1b2f08117e3bd211c64e6aa2>
- php80Extensions.pdo_oci <https://gist.github.com/61115278788f65849dd69f69503342db>
- php80Extensions.pdo_odbc <https://gist.github.com/edf95aa128d2ffdd8cda8e2bbaa81d27>
- php80Extensions.pdo_sqlsrv <https://gist.github.com/3c9a4b7aea7d8d5614d3259d2974eeeb>
- php80Extensions.sqlsrv <https://gist.github.com/722780e0ff9660a8e326d0693deb5daf>
- poco <https://gist.github.com/f903118ac227426361bb722e420fdac7>
- python38Packages.pyodbc <https://gist.github.com/2db08c3ab022af100e45c1f4a5656066>
- python39Packages.pyodbc <https://gist.github.com/9ff86924dddfcaa417ffd2fe9e3dd3c5>
- rubyPackages.tiny_tds <https://gist.github.com/01d9ea92d051afe5a14f599202ee3051> (rubyPackages_2_6.tiny_tds)
- rubyPackages_3_0.tiny_tds <https://gist.github.com/a21aef216e91eec3fc50edb9d6f5fcd2>
- unixODBC <https://gist.github.com/8b8d2bd91dbd995e02f6efe3e635a1a4>
- unixODBCDrivers.mariadb <https://gist.github.com/e74e939e358fe599cd6e932d18bd6ddb>
- unixODBCDrivers.msodbcsql17 <https://gist.github.com/09626be5154af40dbfe8ab17ec259422>
- unixODBCDrivers.psql <https://gist.github.com/5c9c3a80294fdbb9f6e4d5f6991e7805>
- unixODBCDrivers.sqlite <https://gist.github.com/c81951da0d5e383a4564883a1bf58944>
- zabbix.proxy-mysql <https://gist.github.com/3dfbd160485ddcca901cbcc2170162d5> (zabbix50.proxy-mysql)
- zabbix.proxy-pgsql <https://gist.github.com/28976297d2ae7fd9d8f34b35ab7105f4> (zabbix50.proxy-pgsql)
- zabbix.proxy-sqlite <https://gist.github.com/5da54efee0094e237434ed7e821bbc8f> (zabbix50.proxy-sqlite)
- zabbix.server <https://gist.github.com/aae4d33f1d0dbb8f108ee60a1dd7f19e> (zabbix.server-pgsql ,zabbix50.server ,zabbix50.server-pgsql)
- zabbix.server-mysql <https://gist.github.com/772117ed9244e0d7652f84dbcf359f38> (zabbix50.server-mysql)

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/unixODBC/default.nix:14:3:
```
   |
14 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/unixODBC/default.nix:17:5:
```
   |
17 |     license = licenses.lgpl2;
   |     ^
```
