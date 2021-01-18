From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transgui: patch to circumvent v3 rpc issue
Date: Mon, 18 Jan 2021 18:05:05 +0000
Message-ID: <103909.rc559730571@nixpkgs.nixlore.dev>
In-Reply-To: <103909.patch.c0de15d581c9@nixpkgs.nixlore.dev>
References: <103909@nixpkgs.nixlore.dev> <103909.patch.c0de15d581c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103909#discussion_r559730571
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/transgui/default.nix b/pkgs/applications/networking/p2p/transgui/default.nix
> @@ -24,6 +24,8 @@ stdenv.mkDerivation rec {
>      -lgdk_pixbuf-2.0 -lpango-1.0 -latk-1.0 -lcairo -lc -lcrypto
>    ";
>  
> +  patches = [ ./1354.patch ]; #TDDO: remove when transgui updates for transmission-daemon v3 rpc protocol

Please use fetchpatch instead.
