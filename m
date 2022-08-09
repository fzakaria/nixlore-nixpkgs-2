From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: fix build on darwin
Date: Tue, 09 Aug 2022 11:12:03 +0000
Message-ID: <185714.rc941209069@nixpkgs.nixlore.dev>
In-Reply-To: <185714@nixpkgs.nixlore.dev>
References: <185714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185714#discussion_r941209069
X-GitHub-Login: jtojnar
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

Would be nice to include more detailed description of the build failure in the commit message so that in the future, we can check if the patch is still relevant.
