From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move pkg-config into nativeBuildInputs
Date: Thu, 31 Mar 2022 13:21:03 +0000
Message-ID: <166504.rc839597763@nixpkgs.nixlore.dev>
In-Reply-To: <166504.patch.110751e97f80@nixpkgs.nixlore.dev>
References: <166504@nixpkgs.nixlore.dev> <166504.patch.110751e97f80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166504#discussion_r839597763
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/stabber/default.nix b/pkgs/misc/stabber/default.nix
> @@ -19,7 +19,8 @@ stdenv.mkDerivation {
>      mkdir m4
>    '';
>  
> -  buildInputs = [ autoreconfHook pkg-config glib expat libmicrohttpd ];
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ autoreconfHook glib expat libmicrohttpd ];

autoreconfHook
