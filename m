From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xtermcontrol: 3.7 -> 3.8
Date: Sat, 14 Aug 2021 12:08:43 +0000
Message-ID: <133894.c898886250@nixpkgs.nixlore.dev>
In-Reply-To: <133894@nixpkgs.nixlore.dev>
References: <133894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133894#issuecomment-898886250
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133894` at 9a1307bd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- xtermcontrol

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/terminal-emulators/xtermcontrol/default.nix:21:5:
```
   |
21 |     license = lib.licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 133894` at 9a1307bd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- xtermcontrol

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/terminal-emulators/xtermcontrol/default.nix:21:5:
```
   |
21 |     license = lib.licenses.gpl2;
   |     ^
```
