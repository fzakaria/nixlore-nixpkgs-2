From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq: fix cross-compilation
Date: Tue, 30 Jun 2020 11:22:17 +0000
Message-ID: <91422.rc447608133@nixpkgs.nixlore.dev>
In-Reply-To: <91422.patch.65ce697d10fa@nixpkgs.nixlore.dev>
References: <91422@nixpkgs.nixlore.dev> <91422.patch.65ce697d10fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91422#discussion_r447608133
X-GitHub-Login: Mic92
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

Could you also post a link to mailing list archive if available. That makes
it easier to track the upstream status. Thanks!
