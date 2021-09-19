From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Sun, 19 Sep 2021 22:03:42 +0000
Message-ID: <131891.rc711809848@nixpkgs.nixlore.dev>
In-Reply-To: <131891.patch.850fc57f56d9@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev> <131891.patch.850fc57f56d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#discussion_r711809848
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
> @@ -35,7 +37,7 @@ mkYarnPackage rec {
>    packageJSON = ./element-desktop-package.json;
>    yarnNix = ./element-desktop-yarndeps.nix;
>  
> -  nativeBuildInputs = [ makeWrapper ];
> +  nativeBuildInputs = [ makeWrapper makeicns ];

That is missing a conditional on darwin. Should fix the eval error.
