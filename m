From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: 0.32.1 -> 0.32.2; clarify license
Date: Sat, 31 Jul 2021 10:22:01 +0000
Message-ID: <132201.c890325871@nixpkgs.nixlore.dev>
In-Reply-To: <132201@nixpkgs.nixlore.dev>
References: <132201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132201#issuecomment-890325871
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132201` at 15eec211 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages failed to build:

- afew <https://gist.github.com/9095585018c07e9b285bfcb248617cb6>
- alot <https://gist.github.com/cb1c3f38bfcdcb7a2d842c44d1c5f8d4> (python39Packages.alot)
- lieer <https://gist.github.com/2356f45e6322dc086ba76f2cf8645795>
- meli <https://gist.github.com/f2364b7a1ae19cb29b9021ccfbbbf68e>
- python38Packages.alot <https://gist.github.com/eebabf7b5ea3a059989833e2656a4e54>
- python38Packages.notmuch <https://gist.github.com/19ddf7e0872f466c8b98f411a6366715>
- python38Packages.notmuch2 <https://gist.github.com/b60b69e0ffd23f7fc464846c5fc884c4>
- python39Packages.notmuch <https://gist.github.com/760f768adbd76a708306934f9da62be2>
- python39Packages.notmuch2 <https://gist.github.com/3e16cfe9bce89f8a67ad4b3a5970e646>

  9 packages built successfully:

- aerc
- astroid
- haskellPackages.notmuch
- i3status-rust
- muchsync
- neomutt
- notmuch
- notmuch-addrlookup
- notmuch-mutt

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 132201` at 15eec211 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages failed to build:

- afew <https://gist.github.com/81268b829574eed5f0ad2e7c4da43621>
- alot <https://gist.github.com/cbf59ef7f8b5d300aa040a525d51a200> (python39Packages.alot)
- lieer <https://gist.github.com/640fcd4aba59abeb74641377e38a8bd0>
- meli <https://gist.github.com/a2ac78d2526c9b6070c73dff265fba08>
- python38Packages.alot <https://gist.github.com/08142f27c09efff82106eecd5060306c>
- python38Packages.notmuch <https://gist.github.com/e0017f8ad21b06f3baf8f7668d901c3a>
- python38Packages.notmuch2 <https://gist.github.com/99b9ba20b83af520bdb5fcf1a94e6220>
- python39Packages.notmuch <https://gist.github.com/17afd8813baa97e483c7314f32293ecc>
- python39Packages.notmuch2 <https://gist.github.com/f0f9daec7aaed47deb93016d8586325b>

  9 packages built successfully:

- aerc
- astroid
- haskellPackages.notmuch
- i3status-rust
- muchsync
- neomutt
- notmuch
- notmuch-addrlookup
- notmuch-mutt

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchgit`.
Near pkgs/applications/networking/mailreaders/notmuch/default.nix:1:13:
```
  |
1 | { fetchurl, fetchgit, lib, stdenv
  |             ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
