From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Cleanup
Date: Mon, 02 Aug 2021 10:12:44 +0000
Message-ID: <132391.c890903903@nixpkgs.nixlore.dev>
In-Reply-To: <132391@nixpkgs.nixlore.dev>
References: <132391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132391#issuecomment-890903903
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 132391` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages failed to build and already failed to build on hydra master:

- afew: log was empty
- alot: log was empty
- lieer: log was empty
- meli: log was empty
- python38Packages.alot: log was empty
- python38Packages.notmuch: log was empty
- python38Packages.notmuch2: log was empty
- python39Packages.notmuch: log was empty
- python39Packages.notmuch2: log was empty

  1 package failed to build and are new build failure:

- (python39Packages.alot): log was empty

12 packages built:

- aerc
- astroid
- dune-release
- haskellPackages.notmuch
- i3status-rust
- keynav
- mgba
- muchsync
- neomutt
- notmuch
- notmuch-addrlookup
- tahoe-lafs

---

build failures are on target branch.
