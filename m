From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] imv: install .desktop file
Date: Sun, 13 Jun 2021 22:15:56 +0000
Message-ID: <126762.c860277495@nixpkgs.nixlore.dev>
In-Reply-To: <126762@nixpkgs.nixlore.dev>
References: <126762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126762#issuecomment-860277495
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126762` at 34e46d15 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- imv

  2 suggestions:

- warning: unused-argument

Unused argument: `fontconfig`.
Near pkgs/applications/graphics/imv/default.nix:8:3:
```
  |
8 | , fontconfig
  |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/graphics/imv/default.nix:113:5:
```
    |
113 |     license = licenses.gpl2;
    |     ^
```
