From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin-builder: use port 31022 by default
Date: Sun, 18 Jun 2023 01:25:03 +0000
Message-ID: <236389.rc1233170371@nixpkgs.nixlore.dev>
In-Reply-To: <236389.rc1229332745@nixpkgs.nixlore.dev>
References: <236389@nixpkgs.nixlore.dev> <236389.rc1229332745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236389#discussion_r1233170371
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
> @@ -240,5 +241,5 @@ impure-cmds // appleSourcePackages // chooseLibs // {
>        };
>  
>      in
> -      nixos.config.system.build.macos-builder-installer;
> +      nixos.config.system.build.macos-builder-installer) { config = { }; };

Updated :+1:
