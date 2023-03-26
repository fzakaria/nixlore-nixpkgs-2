From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fusesoc: init at 1.12.0
Date: Sun, 26 Mar 2023 12:24:09 +0000
Message-ID: <215001.rc1148543956@nixpkgs.nixlore.dev>
In-Reply-To: <215001.patch.286e27c139ac@nixpkgs.nixlore.dev>
References: <215001@nixpkgs.nixlore.dev> <215001.patch.286e27c139ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215001#discussion_r1148543956
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3725,6 +3725,8 @@ self: super: with self; {
>  
>    fusepy = callPackage ../development/python-modules/fusepy { };
>  
> +  fusesoc = callPackage ../development/python-modules/fusesoc { };

As this is an end-user program, not a library, it might be preferably exported from `pkgs/top-level/all-packages.nix`
