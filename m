From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_14: init at beta 1
Date: Thu, 03 Jun 2021 05:06:32 +0000
Message-ID: <125456.c853565518@nixpkgs.nixlore.dev>
In-Reply-To: <125456@nixpkgs.nixlore.dev>
References: <125456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125456#issuecomment-853565518
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125456` at 285fa468 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- postgresql_14

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/35pnk5kwi26m3ph2bc7dxwjnavpzl8cn-gcc-wrapper-10.3.0/bin/ld' doesn't match anything in file '/nix/store/wqx1qpw4y754rkc1mp2dqbg33ar322ni-postgresql-14beta1/lib/pgxs/src/Makefile.global'
Near pkgs/servers/sql/postgresql/default.nix:158:0:
```
    |
158 |       description = "A powerful, open source object-relational database system";
    | ^
```
