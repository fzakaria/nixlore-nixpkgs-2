From: "corpix" <corpix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: patching out runtime variant detection, fix #114993
Date: Mon, 12 Apr 2021 15:51:35 +0000
Message-ID: <118490.rc611750983@nixpkgs.nixlore.dev>
In-Reply-To: <118490.rc606858269@nixpkgs.nixlore.dev>
References: <118490@nixpkgs.nixlore.dev> <118490.rc606858269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118490#discussion_r611750983
X-GitHub-Login: corpix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/racket/default.nix b/pkgs/development/interpreters/racket/default.nix
> @@ -71,6 +71,7 @@ stdenv.mkDerivation rec {
>    buildInputs = [ fontconfig libffi libtool sqlite gsettings-desktop-schemas gtk3 ]
>      ++ lib.optionals stdenv.isDarwin [ libiconv CoreFoundation ncurses ];
>  
> +  patches = [ ./variant.patch ];

Sure, done
