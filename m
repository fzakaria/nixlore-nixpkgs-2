From: "ysangkok" <ysangkok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: default GHC 9.2 -> 9.4, Stackage 21 and hackage update
Date: Fri, 14 Jul 2023 13:55:05 +0000
Message-ID: <240387.rc1263766998@nixpkgs.nixlore.dev>
In-Reply-To: <240387.patch.72652d46c8a4@nixpkgs.nixlore.dev>
References: <240387@nixpkgs.nixlore.dev> <240387.patch.72652d46c8a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240387#discussion_r1263766998
X-GitHub-Login: ysangkok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
> @@ -69,7 +69,6 @@ in {
>  
>    # Jailbreaks & Version Updates
>  
> -  aeson = doDistribute self.aeson_2_1_2_1;
>    assoc = doJailbreak super.assoc;

Why is this jailbreak still needed? `stackage.yaml` has assoc-1.1 which is compatible.
