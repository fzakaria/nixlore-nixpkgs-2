From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deepin(go-packages): init at 20.8
Date: Wed, 08 Feb 2023 10:26:39 +0000
Message-ID: <213522.rc1099938124@nixpkgs.nixlore.dev>
In-Reply-To: <213522.rc1097075155@nixpkgs.nixlore.dev>
References: <213522@nixpkgs.nixlore.dev> <213522.rc1097075155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213522#discussion_r1099938124
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/default.nix b/pkgs/desktops/deepin/default.nix
> @@ -25,6 +34,15 @@ let
>      deepin-editor = callPackage ./apps/deepin-editor { };
>      deepin-terminal = callPackage ./apps/deepin-terminal { };
>  
> +    #### Go Packages
> +    go-lib = callPackage ./go-package/go-lib { inherit replaceAll; };

I don't think it is fully correct but we can fix that when more things are accumulated.
