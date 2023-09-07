From: "dmadisetti" <dmadisetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ratarmount: init at 0.14.0
Date: Thu, 07 Sep 2023 03:09:54 +0000
Message-ID: <253711.rc1318035939@nixpkgs.nixlore.dev>
In-Reply-To: <253711.patch.5e6a8a643be8@nixpkgs.nixlore.dev>
References: <253711@nixpkgs.nixlore.dev> <253711.patch.5e6a8a643be8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253711#discussion_r1318035939
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5180,6 +5180,8 @@ self: super: with self; {
>  
>    indexed_gzip = callPackage ../development/python-modules/indexed_gzip { };
>  
> +  indexed_zstd = callPackage ../development/python-modules/indexed_zstd { };

Woops. I guess do it the proper way: https://github.com/NixOS/nixpkgs/pull/121412#discussion_r624540323
