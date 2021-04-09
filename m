From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trezord: 2.0.30 -> 2.0.31
Date: Fri, 09 Apr 2021 15:51:58 +0000
Message-ID: <118913.c816778494@nixpkgs.nixlore.dev>
In-Reply-To: <118913@nixpkgs.nixlore.dev>
References: <118913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118913#issuecomment-816778494
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118913` at 7e5922f0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- trezor-suite
- trezord

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/servers/trezord/default.nix:28:5:
```
   |
28 |     license = licenses.lgpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 118913` at 6a9180a1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- trezord
