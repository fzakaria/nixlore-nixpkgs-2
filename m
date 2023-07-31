From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnghttp2_asio: init at unstable 2022-08-11
Date: Mon, 31 Jul 2023 13:05:50 +0000
Message-ID: <245868.rc1279267681@nixpkgs.nixlore.dev>
In-Reply-To: <245868@nixpkgs.nixlore.dev>
References: <245868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245868#discussion_r1279267681
X-GitHub-Login: SuperSandro2000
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

we normally write output near the top between version and src
