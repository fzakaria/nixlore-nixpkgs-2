From: "andrewchambers" <andrewchambers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] janet: 1.16.1 -> 1.20.0
Date: Wed, 02 Feb 2022 11:18:46 +0000
Message-ID: <150618.c1027838344@nixpkgs.nixlore.dev>
In-Reply-To: <150618@nixpkgs.nixlore.dev>
References: <150618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150618#issuecomment-1027838344
X-GitHub-Login: andrewchambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would argue it is not a regression, but it is a breaking change - jpm is no longer included with janet, it is a separate program. I agree a jpm package would be nice, but it is going to be a breaking change regardless since people will need to update their nix configs to add jpm. 

We can hold this PR until someone implements a jpm package if you want - I don't know when that will be.
