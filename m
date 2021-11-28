From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [skip treewide] treewide: treefmt with nixfmt
Date: Sun, 28 Nov 2021 02:09:19 +0000
Message-ID: <147608.rc757832462@nixpkgs.nixlore.dev>
In-Reply-To: <147608@nixpkgs.nixlore.dev>
References: <147608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147608#discussion_r757832462
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/awesomebump/default.nix b/pkgs/applications/graphics/awesomebump/default.nix
> @@ -55,7 +55,8 @@ in mkDerivation {
>  
>    meta = {
>      homepage = "https://github.com/kmkolasinski/AwesomeBump";
> -    description = "A program to generate normal, height, specular or ambient occlusion textures from a single image";
> +    description =
> +      "A program to generate normal, height, specular or ambient occlusion textures from a single image";

This is the kind of formatting why I dislike nixfmt.
