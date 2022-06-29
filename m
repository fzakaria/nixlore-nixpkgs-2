From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add haxePackages.heaps and related libraries
Date: Wed, 29 Jun 2022 14:53:45 +0000
Message-ID: <179191.rc909944135@nixpkgs.nixlore.dev>
In-Reply-To: <179191.patch.411074a6ef78@nixpkgs.nixlore.dev>
References: <179191@nixpkgs.nixlore.dev> <179191.patch.411074a6ef78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179191#discussion_r909944135
X-GitHub-Login: SuperSandro2000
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

Please use 2 spaces to intend, not 3.
