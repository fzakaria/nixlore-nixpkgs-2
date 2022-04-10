From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphene: 1.10.6 -> 1.10.8
Date: Sun, 10 Apr 2022 03:49:36 +0000
Message-ID: <168087.rc846708211@nixpkgs.nixlore.dev>
In-Reply-To: <168087.patch.7aac84dbeaca@nixpkgs.nixlore.dev>
References: <168087@nixpkgs.nixlore.dev> <168087.patch.7aac84dbeaca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168087#discussion_r846708211
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/graphene/default.nix b/pkgs/development/libraries/graphene/default.nix
> @@ -26,12 +28,21 @@ stdenv.mkDerivation rec {
> [...]
> +    sha256 = "P6JQhSktzvyMHatP/iojNGXPmcsxsFxdYerXzS23ojI=";
>    };
>  
>    patches = [
>      # Add option for changing installation path of installed tests.
>      ./0001-meson-add-options-for-tests-installation-dirs.patch
> +
> +    # Disable flaky simd_operators_reciprocal test

Is it really disabling the test?
