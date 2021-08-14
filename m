From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wimlib: 1.13.2 -> 1.13.4
Date: Sat, 14 Aug 2021 20:17:07 +0000
Message-ID: <133873.c898954511@nixpkgs.nixlore.dev>
In-Reply-To: <133873@nixpkgs.nixlore.dev>
References: <133873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133873#issuecomment-898954511
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133873` at 966089cd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- bootiso
- wimlib
- woeusb

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/archivers/wimlib/default.nix:46:5:
```
   |
46 |     license = with licenses; [ gpl3 lgpl3 cc0 ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/archivers/wimlib/default.nix:46:5:
```
   |
46 |     license = with licenses; [ gpl3 lgpl3 cc0 ];
   |     ^
```
