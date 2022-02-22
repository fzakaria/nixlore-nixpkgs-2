From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages.ghc: 8.10.7 -> 9.0.2
Date: Tue, 22 Feb 2022 14:25:02 +0000
Message-ID: <160733.rc812001745@nixpkgs.nixlore.dev>
In-Reply-To: <160733.patch.0dcac2951ff1@nixpkgs.nixlore.dev>
References: <160733@nixpkgs.nixlore.dev> <160733.patch.0dcac2951ff1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160733#discussion_r812001745
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1565,6 +1565,9 @@ self: super: {
>    # Upstream issue: https://github.com/haskell-servant/servant-swagger/issues/129
>    servant-swagger = dontCheck super.servant-swagger;
>  
> +  # waiting for aeson bump

@domenkozar Can you additionally open an issue upstream and link it here? That should make it easier to clean up this override when it becomes unnecessary.
