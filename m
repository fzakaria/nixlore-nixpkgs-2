From: "locallycompact" <locallycompact@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add haxePackages.heaps and related libraries
Date: Wed, 29 Jun 2022 15:27:50 +0000
Message-ID: <179191.rc910111272@nixpkgs.nixlore.dev>
In-Reply-To: <179191.rc909944135@nixpkgs.nixlore.dev>
References: <179191@nixpkgs.nixlore.dev> <179191.rc909944135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179191#discussion_r910111272
X-GitHub-Login: locallycompact
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haxe-packages.nix b/pkgs/top-level/haxe-packages.nix
> @@ -59,6 +59,34 @@ let
> [...]
>        });
>  
> +    format = buildHaxeLib {
> +       libname = "format";
> +       version = "3.5.0";
> +       sha256 = "sha256-5vZ7b+P74uGx0Gb7X/+jbsx5048dO/jv5nqCDtw5y/A=";
> +       meta.description = "A Haxe Library for supporting different file formats";
> +    };

Done
