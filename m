From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pallets-sphinx-theme: init at 2.0.2
Date: Mon, 29 Aug 2022 23:20:37 +0000
Message-ID: <172731.rc957869082@nixpkgs.nixlore.dev>
In-Reply-To: <172731.rc957865944@nixpkgs.nixlore.dev>
References: <172731@nixpkgs.nixlore.dev> <172731.rc957865944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172731#discussion_r957869082
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10352,6 +10352,8 @@ in {
>  
>    sphinx-navtree = callPackage ../development/python-modules/sphinx-navtree { };
>  
> +  sphinx-pallets-theme = callPackage ../development/python-modules/sphinx-pallets-theme { };

The attribute name should reflect the pname and not reorder the words in it.

Good: pallets-sphinx-themes
Bad: sphinx-pallets-theme
