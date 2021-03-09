From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system76-firmware: 1.0.20 -> 1.0.24
Date: Tue, 09 Mar 2021 20:07:10 +0000
Message-ID: <115605.c794388783@nixpkgs.nixlore.dev>
In-Reply-To: <115605@nixpkgs.nixlore.dev>
References: <115605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115605#issuecomment-794388783
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115605` at 1bca0d7b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- system76-firmware <https://gist.github.com/0d4ea018f5214c0ecc5873efc44ecf0d>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/firmware/system76-firmware/default.nix:35:5:
```
   |
35 |     license = lib.licenses.gpl3;
   |     ^
```
