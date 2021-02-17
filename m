From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.docrep: 0.3.1 -> 0.3.2
Date: Wed, 17 Feb 2021 18:52:28 +0000
Message-ID: <113481.c780773165@nixpkgs.nixlore.dev>
In-Reply-To: <113481@nixpkgs.nixlore.dev>
References: <113481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113481#issuecomment-780773165
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113481` at 72ba8aff run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- python37Packages.dask-jobqueue
- python38Packages.dask-jobqueue
- python39Packages.dask-jobqueue

  3 packages built:

- python37Packages.docrep <https://gist.github.com/4776567f3a931bc673dc4adefb493e56>
- python38Packages.docrep <https://gist.github.com/212a72660a923439bab68b32e4707986>
- python39Packages.docrep <https://gist.github.com/c7d1e0990ef1992729d0527e133af8e2>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/docrep/default.nix:30:5:
```
   |
30 |     license = lib.licenses.gpl2;
   |     ^
```
