From: "ysangkok" <ysangkok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: default GHC 9.2 -> 9.4, Stackage 21 and hackage update
Date: Fri, 14 Jul 2023 14:00:12 +0000
Message-ID: <240387.rc1263772465@nixpkgs.nixlore.dev>
In-Reply-To: <240387.patch.72652d46c8a4@nixpkgs.nixlore.dev>
References: <240387@nixpkgs.nixlore.dev> <240387.patch.72652d46c8a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240387#discussion_r1263772465
X-GitHub-Login: ysangkok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
> @@ -63,37 +66,23 @@ self: super: {
> [...]
>    doctest = doDistribute super.doctest_0_21_1;
> -  inspection-testing = doDistribute self.inspection-testing_0_5_0_1; # allows base >= 4.18
> -  OneTuple = doDistribute (dontCheck super.OneTuple_0_4_1_1); # allows base >= 4.18
> -  primitive = doDistribute (dontCheck self.primitive_0_7_4_0); # allows base >= 4.18
> -  http-api-data = doDistribute self.http-api-data_0_5_1; # allows base >= 4.18
> -  attoparsec-iso8601 = doDistribute self.attoparsec-iso8601_1_1_0_0; # for http-api-data-0.5.1
> -  tagged = doDistribute self.tagged_0_8_7; # allows template-haskell-2.20
> +  http-api-data = doDistribute self.http-api-data_0_6; # allows base >= 4.18

Misleading comment, [0.5.1](https://hackage.haskell.org/package/http-api-data-0.5.1) also allows base 4.18
