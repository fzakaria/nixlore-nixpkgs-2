From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] radicale: 2.1.11 -> 3.0.3
Date: Sat, 20 Jun 2020 13:50:04 +0000
Message-ID: <91168.rc443132393@nixpkgs.nixlore.dev>
In-Reply-To: <91168.patch.45bf7757c0a3@nixpkgs.nixlore.dev>
References: <91168@nixpkgs.nixlore.dev> <91168.patch.45bf7757c0a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91168#discussion_r443132393
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16281,9 +16281,10 @@ in
> [...]
>  
>    radicale1 = callPackage ../servers/radicale/1.x.nix { };
> -  radicale2 = callPackage ../servers/radicale { };
> +  radicale2 = callPackage ../servers/radicale/2.x.nix { };
> +  radicale3 = callPackage ../servers/radicale/3.x.nix { };
>  
> -  radicale = radicale2;
> +  radicale = radicale3;

Should this be moved to `aliases.nix`?
