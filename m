From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dracula-theme: 1.3.0 -> 2.0 and rename ant-dracula to dracula-theme
Date: Tue, 06 Oct 2020 07:54:37 +0000
Message-ID: <99704.rc500075690@nixpkgs.nixlore.dev>
In-Reply-To: <99704.patch.0f1be681168c@nixpkgs.nixlore.dev>
References: <99704@nixpkgs.nixlore.dev> <99704.patch.0f1be681168c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99704#discussion_r500075690
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18767,7 +18767,7 @@ in
>  
>    ant-bloody-theme = callPackage ../data/themes/ant-theme/ant-bloody.nix { };
>  
> -  ant-dracula-theme = callPackage ../data/themes/ant-theme/ant-dracula.nix { };
> +  dracula-theme = callPackage ../data/themes/dracula-theme { };

This will break existing configurations. Maybe there should be an error thrown when using the old package that tells you to use the new one and to change the theme name in your config
