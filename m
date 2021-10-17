From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: add musl patches
Date: Sun, 17 Oct 2021 22:42:20 +0000
Message-ID: <141973.rc730488709@nixpkgs.nixlore.dev>
In-Reply-To: <141973.patch.1b8f4c03cfc3@nixpkgs.nixlore.dev>
References: <141973@nixpkgs.nixlore.dev> <141973.patch.1b8f4c03cfc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141973#discussion_r730488709
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bluez/default.nix b/pkgs/os-specific/linux/bluez/default.nix
> @@ -48,6 +49,18 @@ in stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "dev" ] ++ lib.optional doCheck "test";
>  
> +  patches = [

nit: By convention, `patches` should follow `src`, see https://discourse.nixos.org/t/document-attribute-ordering-in-package-expressions/4887.
