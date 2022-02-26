From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.xmlhtml: Disable version checks
Date: Sat, 26 Feb 2022 18:04:22 +0000
Message-ID: <161999.rc815337818@nixpkgs.nixlore.dev>
In-Reply-To: <161999.patch.d957e12ae853@nixpkgs.nixlore.dev>
References: <161999@nixpkgs.nixlore.dev> <161999.patch.d957e12ae853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161999#discussion_r815337818
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -55,6 +55,14 @@ self: super: {
>    # > https://github.com/roelvandijk/numerals
>    numerals = doJailbreak (dontCheck super.numerals);
>  
> +  # xmlhtml's test suite depends on hspec with an invalid boundry range for
> +  # the version we currently track, even though the upper bound is relaxed on

Why can't we use `doJailbreak`?
