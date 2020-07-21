From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq: fix cross-compilation
Date: Tue, 21 Jul 2020 07:26:26 +0000
Message-ID: <91422.rc457891346@nixpkgs.nixlore.dev>
In-Reply-To: <91422.rc447608133@nixpkgs.nixlore.dev>
References: <91422@nixpkgs.nixlore.dev> <91422.rc447608133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91422#discussion_r457891346
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dnsmasq/default.nix b/pkgs/tools/networking/dnsmasq/default.nix
> @@ -19,6 +19,10 @@ stdenv.mkDerivation rec {
>      sha256 = "1yzq6anwgr5rlnwydpszb51cyhp2vjq29b24ck19flbwac1sk73l";
>    };
>  
> +  patches = [
> +    ./makefile-defaults.patch

That's still missing the link to the ML archive, or given there hasn't been too much positive reaction, we might probably just want to fall back to set this in `makeFlags`.
