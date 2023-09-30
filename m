From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jax: reenable pytest-xdist
Date: Sat, 30 Sep 2023 15:31:18 +0000
Message-ID: <258122.c1741790894@nixpkgs.nixlore.dev>
In-Reply-To: <258122@nixpkgs.nixlore.dev>
References: <258122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258122#issuecomment-1741790894
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>My working theory is that without pytest-xdist things are conflicting within the same process, which leads to these crashes. The problem for us is, that upstream does not test without pytest-xdist, so we are on our own on this way.
> 
> The build failing on hydra was also already mentioned in https://github.com/NixOS/nixpkgs/pull/255992#issuecomment-1737115595, where ofborg didn't build the package due to python3Packages.jax not triggering the build, see https://github.com/NixOS/ofborg/issues/577. Please always reference the primary version we're currently using, e.g. python310Packages now, python311Packages soon.
> 
> Please accept the offer to migrate nixpkgs-upkeep to nix-community and let's revert https://github.com/NixOS/nixpkgs/commit/bddafba6a54a4ea07428a6ff0713898f81b25cca.

Ok, I think that makes sense. Let's merge this and then @Mic92 and I can sort out how to migrate nixpkgs-upkeep into nix-community.
