From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uptimed: 0.4.2 -> 0.4.3
Date: Wed, 10 Mar 2021 00:12:44 +0000
Message-ID: <115648.c794639855@nixpkgs.nixlore.dev>
In-Reply-To: <115648@nixpkgs.nixlore.dev>
References: <115648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115648#issuecomment-794639855
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115648` at 74bda8f3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- uptimed <https://gist.github.com/0c77251e2003868a82f4a967ec78e99c>

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/system/uptimed/default.nix:17:3:
```
   |
17 |   meta = with lib; {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/system/uptimed/default.nix:15:15:
```
   |
15 |   patches = [ ./no-var-spool-install.patch ];
   |               ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/system/uptimed/default.nix:26:5:
```
   |
26 |     license = licenses.gpl2;
   |     ^
```
