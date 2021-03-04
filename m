From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqb: 2.0.2 -> 2.0.3
Date: Thu, 04 Mar 2021 19:33:11 +0000
Message-ID: <115116.c790873783@nixpkgs.nixlore.dev>
In-Reply-To: <115116@nixpkgs.nixlore.dev>
References: <115116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115116#issuecomment-790873783
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115116` at b36fde0e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- corosync <https://gist.github.com/9ea588f3ee8fb029ae433d3282e98c8d>
- libqb <https://gist.github.com/c8c5fc26b534844e0fd683fe6af32184>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libqb/default.nix:18:3:
```
   |
18 |   meta = with lib; {
   |   ^
```
