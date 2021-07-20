From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: 2.0.1 -> 2.0.25
Date: Tue, 20 Jul 2021 07:53:55 +0000
Message-ID: <130706.rc672892150@nixpkgs.nixlore.dev>
In-Reply-To: <130706.patch.e444bd981505@nixpkgs.nixlore.dev>
References: <130706@nixpkgs.nixlore.dev> <130706.patch.e444bd981505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130706#discussion_r672892150
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/binaryen/default.nix b/pkgs/development/compilers/binaryen/default.nix
> @@ -2,23 +2,15 @@
> [...]
>      rev = "version_${version}";
> -    sha256 = "1mqpb6yy87aifpbcy0lczi3bp6kddrwi6d0g6lrhjrdxx2kvbdag";
> +    sha256 = "15gvfai3snndlgsppyjjf17xw4bmyhwm2fk07wsvfd9ahi09kn5c";
>    };
>  
> -  patches = [
> -    # Adds --minimize-wasm-changes option required by emscripten 2.0.1
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
