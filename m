From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: 1.18.0 -> 1.19.0
Date: Tue, 09 Feb 2021 08:09:40 +0000
Message-ID: <112450.rc572670115@nixpkgs.nixlore.dev>
In-Reply-To: <112450.patch.9b3c33bc44f3@nixpkgs.nixlore.dev>
References: <112450@nixpkgs.nixlore.dev> <112450.patch.9b3c33bc44f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112450#discussion_r572670115
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wayland/default.nix b/pkgs/development/libraries/wayland/default.nix
> @@ -28,19 +28,14 @@ let
> [...]
>      url = "https://wayland.freedesktop.org/releases/${pname}-${version}.tar.xz";
> -    sha256 = "0k995rn96xkplrapz5k648j651wc43kq817xk1x8280h16gsfxa6";
> +    sha256 = "sha256-uszZAjANNUWBzVrTzEnapJIdVftBaliD4hh1D+8WbRU=";
>    };
>  
>    patches = [
> -    # Fix documentation to be reproducible.
> -    (fetchpatch {

Please remove fetchpatch from inputs.
