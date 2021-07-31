From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3status-rust: 0.20.2 -> 0.20.3
Date: Sat, 31 Jul 2021 04:06:30 +0000
Message-ID: <132187.c890287314@nixpkgs.nixlore.dev>
In-Reply-To: <132187@nixpkgs.nixlore.dev>
References: <132187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132187#issuecomment-890287314
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132187` at a3a0a6ed run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- i3status-rust

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/window-managers/i3/status-rust.nix:56:5:
```
   |
56 |     license = licenses.gpl3;
   |     ^
```
