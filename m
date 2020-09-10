From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcpp: add patch for CVE-2019-14274
Date: Thu, 10 Sep 2020 13:47:59 +0000
Message-ID: <97345.rc486354685@nixpkgs.nixlore.dev>
In-Reply-To: <97345.patch.c60cafa719ba@nixpkgs.nixlore.dev>
References: <97345@nixpkgs.nixlore.dev> <97345.patch.c60cafa719ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97345#discussion_r486354685
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mcpp/default.nix b/pkgs/development/compilers/mcpp/default.nix
> @@ -11,6 +11,12 @@ stdenv.mkDerivation rec {
>  
>    configureFlags = [ "--enable-mcpplib" ];
>  
> +  patches = (fetchpatch {
> +    name = "CVE-2019-14274.patch";
> +    url = "https://github.com/h8liu/mcpp/commit/ea453aca2742be6ac43ba4ce0da6f938a7e5a5d8.patch";
> +    sha256 = "0svkdr3w9b45v6scgzvggw9nsh6a3k7g19fqk0w3vlckwmk5ydzr";
> +  });

sure
