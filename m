From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "notmuch: skip T568-lib-thread"
Date: Sat, 31 Jul 2021 09:50:34 +0000
Message-ID: <132198.c890321907@nixpkgs.nixlore.dev>
In-Reply-To: <132198@nixpkgs.nixlore.dev>
References: <132198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132198#issuecomment-890321907
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132198` at e721776c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- meli <https://gist.github.com/cc5b58e94646bd7eb2395146b9cf841b>

  16 packages built successfully:

- aerc
- afew
- alot (python39Packages.alot)
- astroid
- haskellPackages.notmuch
- i3status-rust
- lieer
- muchsync
- neomutt
- notmuch
- notmuch-addrlookup
- python38Packages.alot
- python38Packages.notmuch
- python38Packages.notmuch2
- python39Packages.notmuch
- python39Packages.notmuch2

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 132198` at e721776c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- meli <https://gist.github.com/cdbd13b5bc51de5f4f1570df51fa2836>

  16 packages built successfully:

- aerc
- afew
- alot (python39Packages.alot)
- astroid
- haskellPackages.notmuch
- i3status-rust
- lieer
- muchsync
- neomutt
- notmuch
- notmuch-addrlookup
- python38Packages.alot
- python38Packages.notmuch
- python38Packages.notmuch2
- python39Packages.notmuch
- python39Packages.notmuch2

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/mailreaders/notmuch/default.nix:100:5:
```
    |
100 |     license     = licenses.gpl3;
    |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
