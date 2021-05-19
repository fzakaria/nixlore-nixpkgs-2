From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmapi: 0.0.13 -> 0.0.15
Date: Wed, 19 May 2021 11:38:07 +0000
Message-ID: <123672.c844018746@nixpkgs.nixlore.dev>
In-Reply-To: <123672@nixpkgs.nixlore.dev>
References: <123672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123672#issuecomment-844018746
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123672` at f2923147 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- rmapi

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, please check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/remarkable/rmapi/default.nix:22:5:
```
   |
22 |     license = licenses.agpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 123672` at f2923147 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- rmapi
- tests.trivial

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, please check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/remarkable/rmapi/default.nix:22:5:
```
   |
22 |     license = licenses.agpl3;
   |     ^
```
