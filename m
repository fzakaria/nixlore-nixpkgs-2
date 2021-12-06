From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaitai-struct-compiler: init at 0.9
Date: Mon, 06 Dec 2021 06:13:35 +0000
Message-ID: <148774.rc762726406@nixpkgs.nixlore.dev>
In-Reply-To: <148774.rc762631478@nixpkgs.nixlore.dev>
References: <148774@nixpkgs.nixlore.dev> <148774.rc762631478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148774#discussion_r762726406
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22270,6 +22270,8 @@ with pkgs;
>  
>    lsiutil = callPackage ../os-specific/linux/lsiutil { };
>  
> +  kaitai_struct = callPackage ../development/compilers/kaitai_struct { };

This is how other distributions named it: https://repology.org/project/kaitai-struct/versions
