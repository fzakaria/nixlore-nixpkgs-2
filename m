From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pict-rs: init at 0.3.0-alpha.37
Date: Wed, 29 Sep 2021 08:47:20 +0000
Message-ID: <139681.rc718291544@nixpkgs.nixlore.dev>
In-Reply-To: <139681.rc718265256@nixpkgs.nixlore.dev>
References: <139681@nixpkgs.nixlore.dev> <139681.rc718265256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139681#discussion_r718291544
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/pict-rs/default.nix b/pkgs/servers/web-apps/pict-rs/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  cargoSha256 = "sha256-F/mqdIjF5QOq5Plnq0DyeFP1+b7dCBcoU9iFxzcaZws=";
> +
> +  # needed for internal protobuf c wrapper library
> +  PROTOC = "${protobuf}/bin/protoc";
> +  PROTOC_INCLUDE = "${protobuf}/include";
> +
> +  buildInputs = [ makeWrapper ] ++ lib.optionals stdenv.isDarwin [ Security ];

ok, I will make a follow up PR for the service and will address those comments there.
Thank you for the review!
