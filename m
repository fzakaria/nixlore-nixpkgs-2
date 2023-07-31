From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnghttp2_asio: init at unstable 2022-08-11
Date: Mon, 31 Jul 2023 18:05:32 +0000
Message-ID: <245868.rc1279698565@nixpkgs.nixlore.dev>
In-Reply-To: <245868.rc1279267681@nixpkgs.nixlore.dev>
References: <245868@nixpkgs.nixlore.dev> <245868.rc1279267681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245868#discussion_r1279698565
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnghttp2_asio/default.nix b/pkgs/development/libraries/libnghttp2_asio/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  buildInputs = [
> +    boost
> +    nghttp2
> +    openssl
> +  ];
> +
> +  outputs = [ "out" "dev" "doc" ];

Fixed.
