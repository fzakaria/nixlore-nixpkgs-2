From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordpress6_1: init at 6.1.1
Date: Wed, 04 Jan 2023 18:15:12 +0000
Message-ID: <209025.rc1061762168@nixpkgs.nixlore.dev>
In-Reply-To: <209025.patch.f9d1f80045d3@nixpkgs.nixlore.dev>
References: <209025@nixpkgs.nixlore.dev> <209025.patch.f9d1f80045d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209025#discussion_r1061762168
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -37887,7 +37887,7 @@ with pkgs;
>  
>    wmutils-opt = callPackage ../tools/X11/wmutils-opt { };
>  
> -  wordpress = callPackage ../servers/web-apps/wordpress { };
> +  inherit (callPackage ../servers/web-apps/wordpress {}) wordpress wordpress6_1;

I don't think we need wordpress here. We can just update the package option of the module.
