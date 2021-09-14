From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-git: 0.19.12 -> 0.19.13
Date: Tue, 14 Sep 2021 05:31:27 +0000
Message-ID: <137726.c918817810@nixpkgs.nixlore.dev>
In-Reply-To: <137726@nixpkgs.nixlore.dev>
References: <137726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137726#issuecomment-918817810
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137726` at 053eff5a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- hydra-unstable
- top-git

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/version-management/git-and-tools/topgit/default.nix:26:5:
```
   |
26 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 137726` at 053eff5a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- hydra-unstable
- top-git

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/version-management/git-and-tools/topgit/default.nix:26:5:
```
   |
26 |     license = licenses.gpl2;
   |     ^
```
