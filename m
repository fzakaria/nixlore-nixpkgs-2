From: "hloeffler" <hloeffler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aide: update metadata
Date: Mon, 19 Oct 2020 19:24:59 +0000
Message-ID: <101086.rc508007179@nixpkgs.nixlore.dev>
In-Reply-To: <101086.rc508003460@nixpkgs.nixlore.dev>
References: <101086@nixpkgs.nixlore.dev> <101086.rc508003460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101086#discussion_r508007179
X-GitHub-Login: hloeffler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/aide/default.nix b/pkgs/tools/security/aide/default.nix
> @@ -19,9 +19,9 @@ stdenv.mkDerivation rec {
>      ];
>  
>    meta = with stdenv.lib; {
> -    homepage = "http://aide.sourceforge.net/";
> +    homepage = "https://aide.github.io/";
>      description = "A file and directory integrity checker";
> -    license = licenses.free;
> +    license = licenses.gpl2;

sure, just learned about: https://github.com/NixOS/nixpkgs/blob/bc62fff2cfbcaf22fd18dac8a360d8e3a3410cfb/lib/licenses.nix#L803
