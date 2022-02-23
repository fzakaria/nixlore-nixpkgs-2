From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages.ghc: 8.10.7 -> 9.0.2
Date: Wed, 23 Feb 2022 21:39:01 +0000
Message-ID: <160733.rc813341575@nixpkgs.nixlore.dev>
In-Reply-To: <160733.patch.376a511e0997@nixpkgs.nixlore.dev>
References: <160733@nixpkgs.nixlore.dev> <160733.patch.376a511e0997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160733#discussion_r813341575
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
> @@ -77,6 +77,9 @@ let
>      in elmPkgs // {
>        inherit elmPkgs;
> 
> +      # We need attoparsec < 0.14 to build elm for now
> +      attoparsec = self.attoparsec_0_13_2_5;

looks good! thanks
