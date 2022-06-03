From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdigidocpp: enable multiple outputs
Date: Fri, 03 Jun 2022 12:34:24 +0000
Message-ID: <175991.rc888901638@nixpkgs.nixlore.dev>
In-Reply-To: <175991.rc888544746@nixpkgs.nixlore.dev>
References: <175991@nixpkgs.nixlore.dev> <175991.rc888544746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175991#discussion_r888901638
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdigidocpp/default.nix b/pkgs/development/libraries/libdigidocpp/default.nix
> @@ -17,10 +17,12 @@ stdenv.mkDerivation rec {
>      xml-security-c xsd zlib xalanc
>    ];
>  
> +  outputs = [ "out" "lib" "dev" "bin" ];

Yeah, but the manpages are rather small, compared to the binary.
