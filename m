From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] tor: 0.4.5.9 -> 0.4.5.10
Date: Mon, 23 Aug 2021 20:18:15 +0000
Message-ID: <135466.c904091823@nixpkgs.nixlore.dev>
In-Reply-To: <135466@nixpkgs.nixlore.dev>
References: <135466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135466#issuecomment-904091823
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135466` at 2bafc080 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- torchat

  3 packages built successfully:

- onionshare
- onionshare-gui
- tor

--------

Result of `nixpkgs-review pr 135466` at 2bafc080 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- torchat

  5 packages built successfully:

- onionshare
- onionshare-gui
- tor
- trezor-suite
- whirlpool-gui

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/security/tor/default.nix:46:15:
```
   |
46 |   patches = [ ./disable-monotonic-timer-tests.patch ];
   |               ^
```
