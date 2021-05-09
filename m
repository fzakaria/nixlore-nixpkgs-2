From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3status-rust: 0.14.7 -> 0.20.0
Date: Sun, 09 May 2021 17:04:49 +0000
Message-ID: <122366.c835844832@nixpkgs.nixlore.dev>
In-Reply-To: <122366@nixpkgs.nixlore.dev>
References: <122366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122366#issuecomment-835844832
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122366` at 2bc02574 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- i3status-rust

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/window-managers/i3/status-rust.nix:45:5:
```
   |
45 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 122366` at 2bc02574 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- i3status-rust
