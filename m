From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql12Packages.repmgr: fix build
Date: Wed, 30 Aug 2023 05:35:08 +0000
Message-ID: <252201.rc1309684987@nixpkgs.nixlore.dev>
In-Reply-To: <252201.rc1309448377@nixpkgs.nixlore.dev>
References: <252201@nixpkgs.nixlore.dev> <252201.rc1309448377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252201#discussion_r1309684987
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/repmgr.nix b/pkgs/servers/sql/postgresql/ext/repmgr.nix
> @@ -23,7 +24,7 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ flex ];
>  
> -  buildInputs = [ postgresql openssl zlib readline curl json_c ];
> +  buildInputs = [ postgresql openssl zlib readline curl json_c libxcrypt ];

Fixed
