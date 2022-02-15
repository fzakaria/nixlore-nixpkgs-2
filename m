From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rustPlatform.bindgenHook: init
Date: Tue, 15 Feb 2022 18:05:28 +0000
Message-ID: <159899.rc807150175@nixpkgs.nixlore.dev>
In-Reply-To: <159899.patch.6d900390cad1@nixpkgs.nixlore.dev>
References: <159899@nixpkgs.nixlore.dev> <159899.patch.6d900390cad1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159899#discussion_r807150175
X-GitHub-Login: Mic92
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

I think there was also one in firefox. But I could also understand if you don't want to tackle this one yet - but it would be a good test.
