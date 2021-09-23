From: "roosemberth" <roosemberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.d-bus: Fix for GHC 8.10.1+
Date: Thu, 23 Sep 2021 13:24:16 +0000
Message-ID: <138937.rc714793389@nixpkgs.nixlore.dev>
In-Reply-To: <138937.rc713899211@nixpkgs.nixlore.dev>
References: <138937@nixpkgs.nixlore.dev> <138937.rc713899211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138937#discussion_r714793389
X-GitHub-Login: roosemberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -605,6 +605,19 @@ self: super: {
> [...]
> +        owner = "Philonous";
> +        repo = "d-bus";
> +        rev = "fb8a948a3b9d51db618454328dbe18fb1f313c70";
> +        hash = "sha256-R7/+okb6t9DAkPVUV70QdYJW8vRcvBdz4zKJT13jb3A=";
> +      };
> +    };
> +  # Add now required extension on recent compilers.
> +  in appendPatch newer ./patches/d-bus-Required-extension-for-ghc-8.10.1-and-up.patch;

I've opened a PR upstream with this and other fixes. I have added the link as a comment.
