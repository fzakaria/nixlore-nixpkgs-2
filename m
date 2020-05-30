From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: postfix: refactored tls certificate configuration
Date: Sat, 30 May 2020 10:25:27 +0000
Message-ID: <89178.rc432829983@nixpkgs.nixlore.dev>
In-Reply-To: <89178.rc432688204@nixpkgs.nixlore.dev>
References: <89178@nixpkgs.nixlore.dev> <89178.rc432688204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89178#discussion_r432829983
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/postfix/default.nix b/pkgs/servers/mail/postfix/default.nix
> @@ -34,7 +34,7 @@ in stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ makeWrapper m4 ];
> -  buildInputs = [ db openssl cyrus_sasl icu libnsl pcre ]
> +  buildInputs = [ db openssl cyrus_sasl icu libnsl pcre cacert ]

Are you sure about that?
