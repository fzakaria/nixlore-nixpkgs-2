From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL2: 2.0.14 -> 2.0.20
Date: Wed, 09 Feb 2022 09:10:12 +0000
Message-ID: <136166.rc802423893@nixpkgs.nixlore.dev>
In-Reply-To: <136166.patch.baee63f5e1af@nixpkgs.nixlore.dev>
References: <136166@nixpkgs.nixlore.dev> <136166.patch.baee63f5e1af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136166#discussion_r802423893
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13962,8 +13962,16 @@ with pkgs;
>  
>    pipenv = callPackage ../development/tools/pipenv {};
>  
> -  pipewire = callPackage ../development/libraries/pipewire {};
> +  pipewire = callPackage ../development/libraries/pipewire {
> +    ffmpeg = ffmpeg.override {

Needs a comment why this is necessary
