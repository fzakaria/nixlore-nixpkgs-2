From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cm256cc: 1.0.5 -> 1.1.0
Date: Sat, 20 Feb 2021 20:22:29 +0000
Message-ID: <113820.c782744045@nixpkgs.nixlore.dev>
In-Reply-To: <113820@nixpkgs.nixlore.dev>
References: <113820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113820#issuecomment-782744045
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113820` at 2a7b9aeb run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- cm256cc <https://gist.github.com/74ad2dc0a1bc753f149c436ba5198a15>
- sdrangel <https://gist.github.com/14e0ce8f095a3c0f343faa4bb828b7da>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/cm256cc/default.nix:22:5:
```
   |
22 |     license = licenses.gpl3;
   |     ^
```
