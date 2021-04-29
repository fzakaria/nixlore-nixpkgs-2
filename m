From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] natron: 2.3.15 -> 2.4.0
Date: Thu, 29 Apr 2021 22:59:04 +0000
Message-ID: <121212.c829649324@nixpkgs.nixlore.dev>
In-Reply-To: <121212@nixpkgs.nixlore.dev>
References: <121212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121212#issuecomment-829649324
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121212` at ab06c1ba run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- natron

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/video/natron/default.nix:126:5:
```
    |
126 |     license = lib.licenses.gpl2;
    |     ^
```
--------

Result of `nixpkgs-review pr 121212` at ab06c1ba run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- natron <https://gist.github.com/c11c8c82e9ca374180732fdb9df263ce>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
