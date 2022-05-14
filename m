From: "gytis-ivaskevicius" <gytis-ivaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add exec, eachSystem, mkApp functions
Date: Sat, 14 May 2022 16:49:35 +0000
Message-ID: <173006.c1126774190@nixpkgs.nixlore.dev>
In-Reply-To: <173006@nixpkgs.nixlore.dev>
References: <173006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173006#issuecomment-1126774190
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin Now that's useful :+1: 

@jtojnar I knew about a couple of them, thought it's about time to give it another shot due to following reasons:
- At this point its actually difficult to find someone not using flakes
- We literally started merging in flakes specific code to nixpkgs like /lib/flakes.nix 
- Flake specific RFC's are being created 

So at this point, I vote for us to merge it since:
- Helps the users by reducing amount of dependencies they need to manage
- In time it alleviates flakes inputs addressing (no longer need to overwrite `flake-utils` input for basically every single flake)
- I can clearly see the community wanting this
