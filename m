From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix for: gtest pkg-config file contains wrong include path
Date: Sat, 17 Oct 2020 20:40:38 +0000
Message-ID: <100873.rc506981868@nixpkgs.nixlore.dev>
In-Reply-To: <100873.patch.b66df0d36e14@nixpkgs.nixlore.dev>
References: <100873@nixpkgs.nixlore.dev> <100873.patch.b66df0d36e14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100873#discussion_r506981868
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtest/default.nix b/pkgs/development/libraries/gtest/default.nix
> @@ -15,6 +15,7 @@ stdenv.mkDerivation rec {
>  
>    patches = [
>      ./fix-cmake-config-includedir.patch
> +    ./fix-pkgconfig-paths.patch

Is it possible to fetchpatch it?
