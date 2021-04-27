From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armadillo: 10.3.0 -> 10.4.1
Date: Tue, 27 Apr 2021 17:55:09 +0000
Message-ID: <120885.c827798869@nixpkgs.nixlore.dev>
In-Reply-To: <120885@nixpkgs.nixlore.dev>
References: <120885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120885#issuecomment-827798869
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120885` at 311dd4dc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- armadillo
- gnss-sdr
- openmolcas

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/armadillo/default.nix:20:15:
```
   |
20 |   patches = [ ./use-unix-config-on-OS-X.patch ];
   |               ^
```
--------

Result of `nixpkgs-review pr 120885` at 311dd4dc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- armadillo
- gnss-sdr
