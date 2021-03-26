From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradm: 3.1-202012071814 -> 3.1-202102241600
Date: Fri, 26 Mar 2021 21:24:58 +0000
Message-ID: <117722.c808516525@nixpkgs.nixlore.dev>
In-Reply-To: <117722@nixpkgs.nixlore.dev>
References: <117722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117722#issuecomment-808516525
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117722` at 99d81f4a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gradm

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/sbin/gradm_pam' doesn't match anything in file 'gradm_defs.h'
Near pkgs/os-specific/linux/gradm/default.nix:45:0:
```
   |
45 |     description = "grsecurity RBAC administration and policy analysis utility";
   | ^
```
--------

Result of `nixpkgs-review pr 117722` at 99d81f4a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gradm <https://gist.github.com/1527712a17af80ed98c9e29119bb71ad>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
