From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdnf: 0.55.2 -> 0.58.0
Date: Fri, 12 Feb 2021 02:15:59 +0000
Message-ID: <112845.c777923928@nixpkgs.nixlore.dev>
In-Reply-To: <112845@nixpkgs.nixlore.dev>
References: <112845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112845#issuecomment-777923928
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112845` at bb7e7d2a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- libdnf <https://gist.github.com/a330e1f40644a29c1570ce3b8da3fba9>
- microdnf <https://gist.github.com/e9e6999ef935ada741bb3af1042c9c9c>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

`patches` should be a list.
Near pkgs/tools/package-management/libdnf/default.nix:15:3:
```
   |
15 |   patches = lib.optionals stdenv.isDarwin [ ./darwin.patch ];
   |   ^
```
- warning: unused-argument

Unused argument: `pcre`.
Near pkgs/tools/package-management/libdnf/default.nix:2:3:
```
  |
2 | , pcre, json_c, libmodulemd, libsmartcols, sqlite, librepo, libyaml, rpm }:
  |   ^
```
