From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: enable pie
Date: Sun, 23 May 2021 19:37:44 +0000
Message-ID: <124188.c846613592@nixpkgs.nixlore.dev>
In-Reply-To: <124188@nixpkgs.nixlore.dev>
References: <124188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124188#issuecomment-846613592
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124188` at 0ba0fda6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  576 packages marked as broken and skipped:

- aqemu
- bareos
- clickshare-csc1
- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.nacl
- gnuradio3_7Packages.osmosdr
- ...

  1930 packages skipped due to time constraints:

- AusweisApp2
- OSCAR
- acoustidFingerprinter
- adminer
- adwaita-qt
- aj-snapshot
- ajour
- albert
- aliza
- amarok (amarok-kf5)
- ...

  10 packages built successfully:

- alerta-server
- inspircd
- movine
- postgresql (postgresql_11)
- postgresqlPackages.pgvector (postgresql11Packages.pgvector)
- postgresql_10
- python38Packages.psycopg2
- rubyPackages_3_0.pg
- rubyPackages_3_0.sequel_pg
- teamspeak_server

  2 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/35pnk5kwi26m3ph2bc7dxwjnavpzl8cn-gcc-wrapper-10.3.0/bin/ld' doesn't match anything in file '/nix/store/gg0g4dd4swpcc78gg5nhb7l39h525c5z-postgresql-11.11/lib/pgxs/src/Makefile.global'
Near pkgs/servers/sql/postgresql/default.nix:160:0:
```
    |
160 |       description = "A powerful, open source object-relational database system";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/35pnk5kwi26m3ph2bc7dxwjnavpzl8cn-gcc-wrapper-10.3.0/bin/ld' doesn't match anything in file '/nix/store/gh953ba0kbmhhvas8zzb6rwiw61vxy5w-postgresql-10.16/lib/pgxs/src/Makefile.global'
Near pkgs/servers/sql/postgresql/default.nix:160:0:
```
    |
160 |       description = "A powerful, open source object-relational database system";
    | ^
```
--------

Result of `nixpkgs-review pr 124188` at 0ba0fda6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  585 packages marked as broken and skipped:

- aqemu
- asymptote
- bareos
- colmapWithCuda
- giada
- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- ...

  1645 packages skipped due to time constraints:

- AusweisApp2
- acoustidFingerprinter
- adminer
- adwaita-qt
- aj-snapshot
- ajour
- albert
- aliza
- ams
- android-file-transfer
- ...

  10 packages built successfully:

- alerta-server
- inspircd
- movine
- postgresql (postgresql_11)
- postgresqlPackages.pgvector (postgresql11Packages.pgvector)
- postgresql_10
- postgresql_9_6
- python38Packages.psycopg2
- python38Packages.sqlalchemy-citext
- teamspeak_server
