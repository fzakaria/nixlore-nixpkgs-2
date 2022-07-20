From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dbx: 0.5.0
Date: Wed, 20 Jul 2022 16:09:34 +0000
Message-ID: <182217.rc925802740@nixpkgs.nixlore.dev>
In-Reply-To: <182217.patch.b079da4c56a4@nixpkgs.nixlore.dev>
References: <182217@nixpkgs.nixlore.dev> <182217.patch.b079da4c56a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182217#discussion_r925802740
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3432,6 +3432,8 @@ with pkgs;
>  
>    dbus-broker = callPackage ../os-specific/linux/dbus-broker { };
>  
> +  dbx = python3Packages.callPackage ../development/python-modules/dbx { };

Either move this into pythonPackages or move the file out of python-modules. If it is a cli that is not used as a dependency the first is highly preferred.
