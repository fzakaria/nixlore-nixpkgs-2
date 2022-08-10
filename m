From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: fix build on darwin
Date: Wed, 10 Aug 2022 00:42:53 +0000
Message-ID: <185714.rc941913105@nixpkgs.nixlore.dev>
In-Reply-To: <185714.rc941209069@nixpkgs.nixlore.dev>
References: <185714@nixpkgs.nixlore.dev> <185714.rc941209069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185714#discussion_r941913105
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libproxy/default.nix b/pkgs/development/libraries/libproxy/default.nix
> @@ -28,6 +28,10 @@ stdenv.mkDerivation rec {
>      hash = "sha256-pqj1LwRdOK2CUu3hYIsogQIXxWzShDuKEbDTbtWkgnQ=";
>    };
>  
> +  patches = [
> +    ./fix-build-on-darwin.patch

Moved to #185853.
