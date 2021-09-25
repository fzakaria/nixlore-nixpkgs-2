From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkShellMinimal: Create an ultra minimal nix-shell
Date: Sat, 25 Sep 2021 05:16:20 +0000
Message-ID: <132617.c927012944@nixpkgs.nixlore.dev>
In-Reply-To: <132617@nixpkgs.nixlore.dev>
References: <132617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132617#issuecomment-927012944
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is nice to see, I just recently copied a version of this into my repo after reading the related blog post. A thought, related to some open questions:

Could this either be (1) more flexible, allowing the user to opt-in to things like completions, or (2) be the basis of a number of functions, similar to some of the pkgs/trivial functions that often minimally build upon each other?

Along those lines, if this is added to nixpkgs, the API sort of immediately becomes somewhat frozen. Not sure if @zimbatm and @fzakaria chatted? Is there a ton of benefit to this being in nixpkgs vs outside? With flakes and an external repo, one would be free to alter the API, basically at any time.
