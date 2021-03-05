From: "q3k" <q3k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kubernetes: extract module from nixpkgs into out-of-tree flake
Date: Fri, 05 Mar 2021 13:41:03 +0000
Message-ID: <115179.c791425758@nixpkgs.nixlore.dev>
In-Reply-To: <115179@nixpkgs.nixlore.dev>
References: <115179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115179#issuecomment-791425758
X-GitHub-Login: q3k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a [user](https://cs.hackerspace.pl/hscloud/-/tree/cluster/nix) of (significantly forked and hacked) k8s nixos machinery, my (unrequested) kneejerk reaction/opinion is:

I'm not a fan of fragmenting nixpkgs, but that's a general issue I have with flakes. But this is not a discussion fit for this issue, if flakes are now mainstream then there's no sense in me pushing back.
 
**However**, if this means we finally get to implement a clean split between *'barebones, low-level, thin wrapper modules'* and *'high-level nixos machinery for opinionated clusters'*, then let's do this. If time permits, I would love to contribute to this new barebones set of modules, as this would let me unfork some of hscloud's kubernetes code.
