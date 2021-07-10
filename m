From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update math classes
Date: Sat, 10 Jul 2021 04:42:13 +0000
Message-ID: <129766.c877564678@nixpkgs.nixlore.dev>
In-Reply-To: <129766@nixpkgs.nixlore.dev>
References: <129766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129766#issuecomment-877564678
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129766` at fdfbe869 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- coqPackages.math-classes

  1 suggestion:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/build-support/coq/default.nix:75:3:
```
   |
75 |   meta = ({ platforms = coq.meta.platforms; } //
   |   ^
```
