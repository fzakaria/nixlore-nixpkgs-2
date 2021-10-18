From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: add musl patches
Date: Mon, 18 Oct 2021 06:56:19 +0000
Message-ID: <141973.rc730618059@nixpkgs.nixlore.dev>
In-Reply-To: <141973.rc730488709@nixpkgs.nixlore.dev>
References: <141973@nixpkgs.nixlore.dev> <141973.rc730488709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141973#discussion_r730618059
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bluez/default.nix b/pkgs/os-specific/linux/bluez/default.nix
> @@ -48,6 +49,18 @@ in stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "dev" ] ++ lib.optional doCheck "test";
>  
> +  patches = [

fixed
