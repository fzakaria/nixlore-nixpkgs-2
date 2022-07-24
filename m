From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freshBootstrapTools: rename from stdenvBootstrapTools
Date: Sun, 24 Jul 2022 08:20:40 +0000
Message-ID: <182058.c1193270668@nixpkgs.nixlore.dev>
In-Reply-To: <182058@nixpkgs.nixlore.dev>
References: <182058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182058#issuecomment-1193270668
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you pick a repository, branch, expression and possibly a set of platforms to run on

Yes, but where is the list of repository/branch/expressions that are run automatically? In other words, from your link:

> Nix expression: 	pkgs/top-level/release.nix in input nixpkgs

Where did pkgs/top-level/release.nix come from?

Similarly, on [this page](https://hydra.nixos.org/jobset/nixpkgs/cross-trunk#tabs-configuration), where did pkgs/top-level/release-cross.nix come from?

There must be a list of "entry points into nixpkgs" somewhere in the hydra.nixos.org configuration. I've never been able to find that list.

I suspect that if the root cause of the problem in this PR is some kind of name-collision, it would be in whatever merges these entry points together.
