From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq: fix cross-compilation
Date: Tue, 21 Jul 2020 16:06:03 +0000
Message-ID: <91422.rc458214867@nixpkgs.nixlore.dev>
In-Reply-To: <91422.rc447608133@nixpkgs.nixlore.dev>
References: <91422@nixpkgs.nixlore.dev> <91422.rc447608133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91422#discussion_r458214867
X-GitHub-Login: betaboon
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

i might be able to take care of this in the coming days. but can't promise as I'm currently very busy.
