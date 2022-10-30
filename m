From: "crertel" <crertel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mattermost: huge rewrite/refactor
Date: Sun, 30 Oct 2022 22:41:21 +0000
Message-ID: <198040.c1296367809@nixpkgs.nixlore.dev>
In-Reply-To: <198040@nixpkgs.nixlore.dev>
References: <198040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198040#issuecomment-1296367809
X-GitHub-Login: crertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Sorry to poke in, but occasionally I check to see if we're getting new stuff yet.)

@Kranzes I hear what you're saying, but removing plugins support (however imperfect the implementation may be) would break my community's Mattermost instance that's been working with Nix for a while now. The current thing "just works" once we've figured out the location/shas/etc. of the plugins we want to use.

(Does this play well with plugins more generally? Ehhhhhh. Does it make the marketplace survive updates or whatever? eeeeeeehhhhhhhhhh. Does it work Well Enough and would removing it hurt us? Yes.)

Please don't break userspace and existing functionality in the pursuit of purity. How else could we move forward?
