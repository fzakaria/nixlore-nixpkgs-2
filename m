From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armadillo: 10.2.1 -> 10.2.2
Date: Sun, 28 Feb 2021 21:26:40 +0000
Message-ID: <114685.c787525963@nixpkgs.nixlore.dev>
In-Reply-To: <114685@nixpkgs.nixlore.dev>
References: <114685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114685#issuecomment-787525963
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114685` at 61c2665a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gnss-sdr <https://gist.github.com/a3ab7c0b11aa543e6fcaf18e7d5c8ee3>

  1 package built:

- armadillo <https://gist.github.com/64a2866940c851c5dae642d9dfc12d1d>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/armadillo/default.nix:20:15:
```
   |
20 |   patches = [ ./use-unix-config-on-OS-X.patch ];
   |               ^
```
