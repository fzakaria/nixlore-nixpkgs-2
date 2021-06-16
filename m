From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csound: 6.15.0 -> 6.16.0
Date: Wed, 16 Jun 2021 14:39:27 +0000
Message-ID: <127004.c862438035@nixpkgs.nixlore.dev>
In-Reply-To: <127004@nixpkgs.nixlore.dev>
References: <127004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127004#issuecomment-862438035
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127004` at 87554b52 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- csound-qt
- hyper-haskell

  4 packages built successfully:

- csound
- faust2csound
- liquidwar
- solfege

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/csound/default.nix:44:5:
```
   |
44 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 127004` at 87554b52 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- csound-qt
- faust2csound

  3 packages built successfully:

- csound
- liquidwar
- solfege
