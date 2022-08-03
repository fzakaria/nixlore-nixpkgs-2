From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfido2: Add openssl to propagatedBuildInputs
Date: Wed, 03 Aug 2022 18:47:19 +0000
Message-ID: <184510.rc937022252@nixpkgs.nixlore.dev>
In-Reply-To: <184510.patch.272864df3fac@nixpkgs.nixlore.dev>
References: <184510@nixpkgs.nixlore.dev> <184510.patch.272864df3fac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184510#discussion_r937022252
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfido2/default.nix b/pkgs/development/libraries/libfido2/default.nix
> @@ -26,6 +26,8 @@ stdenv.mkDerivation rec {
>      ++ lib.optionals stdenv.isDarwin [ hidapi ]
>      ++ lib.optionals stdenv.isLinux [ udev ];
>  
> +  propagatedBuildInputs = [ openssl ];

I think you should remove openssl from buildInputs
