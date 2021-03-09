From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reiser4progs: 2.0.1 -> 2.0.4
Date: Tue, 09 Mar 2021 16:48:08 +0000
Message-ID: <115534.c794148583@nixpkgs.nixlore.dev>
In-Reply-To: <115534@nixpkgs.nixlore.dev>
References: <115534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115534#issuecomment-794148583
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115534` at 70f4a613 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- reiser4progs <https://gist.github.com/f681a31b3620a0be3764eaa638decc62>

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/filesystems/reiser4progs/default.nix:25:3:
```
   |
25 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/filesystems/reiser4progs/default.nix:29:5:
```
   |
29 |     license = licenses.gpl2;
   |     ^
```
