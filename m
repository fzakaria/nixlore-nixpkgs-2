From: "roosemberth" <roosemberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.d-bus: Fix for GHC 8.10.1+
Date: Thu, 23 Sep 2021 13:24:12 +0000
Message-ID: <138937.rc714793337@nixpkgs.nixlore.dev>
In-Reply-To: <138937.rc713898163@nixpkgs.nixlore.dev>
References: <138937@nixpkgs.nixlore.dev> <138937.rc713898163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138937#discussion_r714793337
X-GitHub-Login: roosemberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -605,6 +605,19 @@ self: super: {
>      '';
>    });
>  
> +  d-bus = let
> +    # Unreleased version for reasons...

I have created an issue for this and added its link to the file.
