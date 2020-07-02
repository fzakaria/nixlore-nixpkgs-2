From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tokenizers: init at 0.8.0
Date: Thu, 02 Jul 2020 15:24:21 +0000
Message-ID: <91342.rc449081038@nixpkgs.nixlore.dev>
In-Reply-To: <91342.rc449069170@nixpkgs.nixlore.dev>
References: <91342@nixpkgs.nixlore.dev> <91342.rc449069170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91342#discussion_r449081038
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1490,6 +1490,9 @@ in {
>      inherit (pkgs) sentencepiece pkgconfig;
>    };
>  
> +  tokenizers = disabledIf (!isPy3k)
> +    (callPackage ../development/python-modules/tokenizers { });

Added.
