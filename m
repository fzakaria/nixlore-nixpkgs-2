From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepalived: 2.2.1 -> 2.2.2
Date: Thu, 11 Mar 2021 18:16:37 +0000
Message-ID: <115969.c796941366@nixpkgs.nixlore.dev>
In-Reply-To: <115969@nixpkgs.nixlore.dev>
References: <115969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115969#issuecomment-796941366
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115969` at 1b3b781e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- keepalived <https://gist.github.com/92d064780ef050fab747bbe237a1f33e>

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/networking/keepalived/default.nix:32:3:
```
   |
32 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/keepalived/default.nix:35:5:
```
   |
35 |     license = licenses.gpl2;
   |     ^
```
