From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaitai-struct-compiler: init at 0.9
Date: Sun, 05 Dec 2021 23:20:08 +0000
Message-ID: <148774.rc762631478@nixpkgs.nixlore.dev>
In-Reply-To: <148774.patch.4e3fcf681696@nixpkgs.nixlore.dev>
References: <148774@nixpkgs.nixlore.dev> <148774.patch.4e3fcf681696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148774#discussion_r762631478
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22270,6 +22270,8 @@ with pkgs;
>  
>    lsiutil = callPackage ../os-specific/linux/lsiutil { };
>  
> +  kaitai_struct = callPackage ../development/compilers/kaitai_struct { };

A `kaitaistruct` attribute already exists... && same hyphen remark as `pname`
