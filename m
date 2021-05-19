From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty: 0.7.2 -> 0.8.0
Date: Wed, 19 May 2021 19:26:39 +0000
Message-ID: <123714.c844403033@nixpkgs.nixlore.dev>
In-Reply-To: <123714@nixpkgs.nixlore.dev>
References: <123714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123714#issuecomment-844403033
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123714` at 98a24ebb run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- alacritty
- tests.trivial
- wio

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'xdg-open' doesn't match anything in file 'alacritty/src/config/mouse.rs'
Near pkgs/applications/terminal-emulators/alacritty/default.nix:129:0:
```
    |
129 |     description = "A cross-platform, GPU-accelerated terminal emulator";
    | ^
```
--------

Result of `nixpkgs-review pr 123714` at 98a24ebb run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- alacritty
- wio
