From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] haskellPackages: update stackage and hackage
Date: Sat, 13 Aug 2022 16:29:45 +0000
Message-ID: <185755.c1214185632@nixpkgs.nixlore.dev>
In-Reply-To: <185755@nixpkgs.nixlore.dev>
References: <185755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185755#issuecomment-1214185632
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Kiwi It looks like brick has updated to version 1.0, which causes matterhorn to break again. In [323f8b5](https://github.com/NixOS/nixpkgs/pull/185755/commits/323f8b5d00065fde1b32af8a737e9b67875d6da2) I removed the matterhorn and brick overrides in order to start trying to get rid of eval errors.
> 
> If you wanted to fix this, I suggest first reverting my commit here and building on that revert. Unless there are patches floating around for matterhorn + brick-1.0, it might just be easiest to generate brick-0.70 and brick-skylight in `extra-packages` in `pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml`, and then use them with matterhorn. That will keep us from having to update these overrides everytime a new version of brick is released.

Fixed the problem in [d8bddf3](https://github.com/NixOS/nixpkgs/pull/185755/commits/d8bddf35281fc7b9efffeece0f6530b99bcf61bd).
