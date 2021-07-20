From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csound: 6.16.0 -> 6.16.2
Date: Tue, 20 Jul 2021 03:38:35 +0000
Message-ID: <130684.c883026322@nixpkgs.nixlore.dev>
In-Reply-To: <130684@nixpkgs.nixlore.dev>
References: <130684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130684#issuecomment-883026322
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130684` at ca2db83a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- csound
- csound-qt
- faust2csound
- liquidwar
- solfege

--------

Result of `nixpkgs-review pr 130684` at ca2db83a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- hyper-haskell

  5 packages built successfully:

- csound
- csound-qt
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
