From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uptimed nixos/uptimed: switch to /var/lib/ and fix perms
Date: Thu, 22 Jul 2021 16:56:33 +0000
Message-ID: <131020.c885065829@nixpkgs.nixlore.dev>
In-Reply-To: <131020@nixpkgs.nixlore.dev>
References: <131020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131020#issuecomment-885065829
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131020` at ac900fbb run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- uptimed

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/system/uptimed/default.nix:32:5:
```
   |
32 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/system/uptimed/default.nix:15:15:
```
   |
15 |   patches = [ ./no-var-spool-install.patch ];
   |               ^
```
--------

Result of `nixpkgs-review pr 131020` at ac92d997 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- uptimed

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/system/uptimed/default.nix:15:15:
```
   |
15 |   patches = [ ./no-var-spool-install.patch ];
   |               ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/system/uptimed/default.nix:32:5:
```
   |
32 |     maintainers = with maintainers; [ ];
   |     ^
```
