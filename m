From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mysql: 8.0.22 -> 8.0.25
Date: Fri, 09 Jul 2021 04:33:36 +0000
Message-ID: <129661.c876905860@nixpkgs.nixlore.dev>
In-Reply-To: <129661@nixpkgs.nixlore.dev>
References: <129661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129661#issuecomment-876905860
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129661` at d44293e8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- libmysqlconnectorcpp

  1 package built successfully:

- mysql80

  3 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/sql/mysql/8.0.x.nix:76:5:
```
   |
76 |     license = licenses.gpl2;
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/sql/mysql/8.0.x.nix:17:5:
```
   |
17 |     ./abi-check.patch
   |     ^
```
- warning: unused-argument

Unused argument: `perl`.
Near pkgs/servers/sql/mysql/8.0.x.nix:3:12:
```
  |
3 | , numactl, perl, cctools, CoreServices, developer_cmds, libtirpc, rpcsvc-proto, curl
  |            ^
```
--------

Result of `nixpkgs-review pr 129661` at d44293e8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- libmysqlconnectorcpp

  1 package built successfully:

- mysql80
