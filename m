From: "thatsmydoing" <thatsmydoing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redis: build with TLS support
Date: Mon, 04 Jan 2021 02:13:59 +0000
Message-ID: <107860.rc551089304@nixpkgs.nixlore.dev>
In-Reply-To: <107860.rc549700821@nixpkgs.nixlore.dev>
References: <107860@nixpkgs.nixlore.dev> <107860.rc549700821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107860#discussion_r551089304
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/redis/default.nix b/pkgs/servers/nosql/redis/default.nix
> @@ -18,14 +20,17 @@ stdenv.mkDerivation rec {
>      ''}
>    '';
>  
> -  buildInputs = [ lua pkgconfig ] ++ stdenv.lib.optional (stdenv.isLinux && !stdenv.hostPlatform.isMusl) systemd;
> +  buildInputs = [ lua pkgconfig ]

Done!
