From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-magic: 0.4.18 -> 0.4.20
Date: Thu, 11 Feb 2021 16:12:32 +0000
Message-ID: <112786.rc574629859@nixpkgs.nixlore.dev>
In-Reply-To: <112786.patch.e85efdc00237@nixpkgs.nixlore.dev>
References: <112786@nixpkgs.nixlore.dev> <112786.patch.e85efdc00237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112786#discussion_r574629859
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6331,7 +6331,9 @@ in {
>  
>    python-lzo = callPackage ../development/python-modules/python-lzo { inherit (pkgs) lzo; };
>  
> -  python_magic = callPackage ../development/python-modules/python-magic { };
> +  python-magic = callPackage ../development/python-modules/python-magic { };
> +  python_magic = self.python-magic; # Old attr, 2021-02-10

Is this used anywhere in nixpkgs? If not we might change it without an alias.
