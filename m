From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-wormhole-rs: 0.3.0 -> 0.5.0
Date: Sat, 28 May 2022 21:02:39 +0000
Message-ID: <174626.c1140329242@nixpkgs.nixlore.dev>
In-Reply-To: <174626@nixpkgs.nixlore.dev>
References: <174626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174626#issuecomment-1140329242
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please also add the alias like in #174628. I think that the full name will making it easier to find the package via the search (especially since we don't really have a tagging system), but people that know the application are likely to just try `nix-shell -p wormhole-rs` given that this is the binary name.

I think we should be looking at the name of the package in other repositories, but not at the name of the binary itself.
For this package, we don't have enough statistics yet (https://repology.org/project/magic-wormhole-rs/versions). So I would suggest postponing this proposal, maybe?
