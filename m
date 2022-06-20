From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate modules docs to markdown
Date: Mon, 20 Jun 2022 16:50:16 +0000
Message-ID: <175586.c1160663071@nixpkgs.nixlore.dev>
In-Reply-To: <175586@nixpkgs.nixlore.dev>
References: <175586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175586#issuecomment-1160663071
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgot to share my thoughts: this is great. There are currently at least three places where the "NixOS module system option documentation rendering logic" is defined: nixpkgs, [nmd](https://gitlab.com/rycee/nmd/) (used by Home Manager, ping @rycee), and [nixos-search](https://github.com/NixOS/nixos-search/blob/main/flake-info/src/data/pandoc.rs). It would be nice to unify the three. Merging this now would break some options at nixos-search. Maybe I'll find the energy to port the changes there soon.
