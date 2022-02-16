From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rustPlatform.bindgenHook: init
Date: Wed, 16 Feb 2022 21:16:07 +0000
Message-ID: <159899.rc808460113@nixpkgs.nixlore.dev>
In-Reply-To: <159899.rc807150175@nixpkgs.nixlore.dev>
References: <159899@nixpkgs.nixlore.dev> <159899.rc807150175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159899#discussion_r808460113
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wluma/default.nix b/pkgs/tools/wayland/wluma/default.nix
> @@ -24,25 +24,14 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
>    buildInputs = [
>      udev
> -    v4l-utils.lib
> +    v4l-utils
>    ];
>  
> -  LIBCLANG_PATH="${llvmPackages.libclang.lib}/lib";

I added a commit for firefox. it builds.
