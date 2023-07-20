From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.PyLaTeX: init at 1.4.2
Date: Thu, 20 Jul 2023 09:11:17 +0000
Message-ID: <203093.rc1269177463@nixpkgs.nixlore.dev>
In-Reply-To: <203093.patch.20172d624ead@nixpkgs.nixlore.dev>
References: <203093@nixpkgs.nixlore.dev> <203093.patch.20172d624ead@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203093#discussion_r1269177463
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8036,6 +8036,8 @@ self: super: with self; {
>  
>    pylatexenc = callPackage ../development/python-modules/pylatexenc { };
>  
> +  pylatex = callPackage ../development/python-modules/pylatex { };

It might make sense to ensure these are properly ordered alphabetically as well.
