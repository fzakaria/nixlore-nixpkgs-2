From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: Fix update.pl script for MPS and update
Date: Fri, 30 Jul 2021 09:20:20 +0000
Message-ID: <132043.c889761538@nixpkgs.nixlore.dev>
In-Reply-To: <132043@nixpkgs.nixlore.dev>
References: <132043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132043#issuecomment-889761538
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132043` at 544e20e2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- jetbrains.clion <https://gist.github.com/f27704af57443c3dc347775445627a28>
- jetbrains.datagrip <https://gist.github.com/7bdef6a71978b5932170e7e07095abb6>
- jetbrains.goland <https://gist.github.com/f3ab64d4bfb7741f1d7b91ba8c924956>
- jetbrains.mps <https://gist.github.com/95ee54997a77dd10c06f85fdbe7aec85>
- jetbrains.phpstorm <https://gist.github.com/cab101be95e5ab4f63b42efed9b86636>
- jetbrains.pycharm-community <https://gist.github.com/fca1630f7d17a12b42d4ab7fe7279e7e>
- jetbrains.pycharm-professional <https://gist.github.com/3e2ca76b38711b429f394ea387608dc2>
- jetbrains.rider <https://gist.github.com/535b8973aa8e8cf64bae49a580b0808f>
- jetbrains.ruby-mine <https://gist.github.com/8e80135fcff1e56c0bd57bc5217c8a47>
- jetbrains.webstorm <https://gist.github.com/9aa70ed78f394d269d935b4c148a5b46>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 132043` at 544e20e2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- jetbrains.clion <https://gist.github.com/f533a91ceee79b29fcec978d5f87600f>
- jetbrains.datagrip <https://gist.github.com/fc84a9ffeeca08d117fa13e878594e5d>
- jetbrains.goland <https://gist.github.com/674d91fcb8eff2af606f84f96a03b628>
- jetbrains.idea-community <https://gist.github.com/041ee2d6ea69a9ab4393aa2d2a70f546>
- jetbrains.idea-ultimate <https://gist.github.com/c7a3c0bee882a5cc454167a7c212f6d1>
- jetbrains.phpstorm <https://gist.github.com/b832a3f38d0321cbc09f4e28c19bec20>
- jetbrains.pycharm-community <https://gist.github.com/9cbe0c4c4a37e4e7c36157be3796eafa>
- jetbrains.pycharm-professional <https://gist.github.com/c22e9f349960867887628971dbde6641>
- jetbrains.ruby-mine <https://gist.github.com/8e4fe66bb3dff7c3b318948bdc0277bc>
- jetbrains.webstorm <https://gist.github.com/bdbde8323b6c490fd6093fab1e6c7285>

  2 packages built successfully:

- jetbrains.mps
- jetbrains.rider

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/jetbrains/default.nix:170:9:
```
    |
170 |         maintainers = with maintainers; [ ];
    |         ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/jetbrains/default.nix:66:9:
```
   |
66 |         maintainers = with maintainers; [ ];
   |         ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
