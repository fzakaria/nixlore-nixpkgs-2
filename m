From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove buildPackages usage in nativeBuildInputs
Date: Sun, 18 Dec 2022 22:39:10 +0000
Message-ID: <206766.rc1051678274@nixpkgs.nixlore.dev>
In-Reply-To: <206766.rc1051676769@nixpkgs.nixlore.dev>
References: <206766@nixpkgs.nixlore.dev> <206766.rc1051676769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206766#discussion_r1051678274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/generic-v3.nix b/pkgs/development/libraries/protobuf/generic-v3.nix
> @@ -30,7 +30,7 @@ mkProtobufDerivation = buildProtobuf: stdenv: stdenv.mkDerivation {
>        --replace 'tmpnam(b)' '"'$TMPDIR'/foo"'
>    '';
>  
> -  nativeBuildInputs = [ autoreconfHook buildPackages.which buildPackages.stdenv.cc buildProtobuf ];
> +  nativeBuildInputs = [ autoreconfHook which buildPackages.stdenv.cc buildProtobuf ];

none unless I forgot something how stdenv works.
