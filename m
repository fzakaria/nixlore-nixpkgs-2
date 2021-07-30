From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] less: 581.2 -> 590
Date: Fri, 30 Jul 2021 15:53:27 +0000
Message-ID: <132081.c889984888@nixpkgs.nixlore.dev>
In-Reply-To: <132081@nixpkgs.nixlore.dev>
References: <132081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132081#issuecomment-889984888
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132081` at d4c1ebec run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- ovftool
- spark

  17 packages failed to build:

- awscli <https://gist.github.com/be55ee421332f36a2905547ffb901609>
- bash-my-aws <https://gist.github.com/9cccbbec5f036b1d70e304c2849da626>
- flutter <https://gist.github.com/658b25db6552bfc0454e9a3f576bb2f0> (flutterPackages.stable)
- git-recent <https://gist.github.com/4b14b4226f398d2edb8371c2c8703785>
- git-remote-codecommit <https://gist.github.com/9e36748871f2bad129dd498b768485e7>
- gitRepo <https://gist.github.com/89155c2663e4d8e0afe27a348209e8f7>
- home-manager <https://gist.github.com/2bb943aa1b535df4ea4fbba4ddbe56ae>
- iceshelf <https://gist.github.com/8429b2ff3e92d0d774bdd122de2613a4>
- less <https://gist.github.com/77b9bfe4059e22f860bfb5145cf75e2c>
- nimbo <https://gist.github.com/933259ee3f89db357d5af809fbeea425>
- powershell <https://gist.github.com/6258d2d281a10a949883ffb053a02a11>
- python38Packages.ydiff <https://gist.github.com/38036adac199b3ee839549358f7fcec1>
- ydiff <https://gist.github.com/5f360dceab14f520db5bf8482517f621> (python39Packages.ydiff)
- ranger <https://gist.github.com/9166921a318da953ba158ca954dbfefd>
- ssm-session-manager-plugin <https://gist.github.com/aa727122c8bc335b31c1f2b1d7351041>
- steam <https://gist.github.com/73a24657caacf1e4f63d163c83900604>
- unison-ucm <https://gist.github.com/6ad837b3c68e3598dfa9a91733aecc5a>

  243 packages skipped due to time constraints:

- R
- Sylk
- altair
- android-studio (androidStudioPackages.stable)
- androidStudioPackages.beta
- androidStudioPackages.canary
- androidStudioPackages.dev
- anki-bin
- appimage-run
- apple-music-electron
- ...

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/less/default.nix:21:5:
```
   |
21 |     license = licenses.gpl3;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
