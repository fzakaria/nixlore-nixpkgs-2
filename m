From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armadillo: 10.5.1 -> 10.5.2
Date: Mon, 14 Jun 2021 18:29:18 +0000
Message-ID: <126860.c860899780@nixpkgs.nixlore.dev>
In-Reply-To: <126860@nixpkgs.nixlore.dev>
References: <126860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126860#issuecomment-860899780
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126860` at 506c862f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- armadillo
- gnss-sdr

--------

Result of `nixpkgs-review pr 126860` at 506c862f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- armadillo
- gnss-sdr
- openmolcas

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/armadillo/default.nix:20:15:
```
   |
20 |   patches = [ ./use-unix-config-on-OS-X.patch ];
   |               ^
```
