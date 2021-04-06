From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.22.06 -> 6.22.08
Date: Tue, 06 Apr 2021 07:55:46 +0000
Message-ID: <118643.c813912355@nixpkgs.nixlore.dev>
In-Reply-To: <118643@nixpkgs.nixlore.dev>
References: <118643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118643#issuecomment-813912355
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118643` at 1d932434 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- yoda-with-root

  4 packages skipped due to time constraints:

- fastnlo
- hepmc3
- python38Packages.hepmc3
- python39Packages.hepmc3

  1 package built successfully:

- root

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/science/misc/root/default.nix:23:5:
```
   |
23 |     ./sw_vers.patch
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/science/misc/root/default.nix:97:5:
```
   |
97 |     license = licenses.lgpl21;
   |     ^
```
--------

Result of `nixpkgs-review pr 118643` at 1d932434 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- yoda-with-root

  4 packages skipped due to time constraints:

- fastnlo
- hepmc3
- python38Packages.hepmc3
- python39Packages.hepmc3

  1 package built successfully:

- root
