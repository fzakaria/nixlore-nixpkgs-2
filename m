From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coq: 8.17.1 -> 8.18.0
Date: Fri, 15 Sep 2023 21:21:39 +0000
Message-ID: <255303.rc1327800688@nixpkgs.nixlore.dev>
In-Reply-To: <255303.patch.7c62a3beef5f@nixpkgs.nixlore.dev>
References: <255303@nixpkgs.nixlore.dev> <255303.patch.7c62a3beef5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255303#discussion_r1327800688
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15720,7 +15720,7 @@ with pkgs;
>  
>    comby = callPackage ../development/tools/comby { };
>  
> -  inherit (coqPackages) compcert;
> +  inherit (coqPackages_8_17) compcert;

Why pinning `compcert`?
