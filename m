From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix compiling and linking the php plugin in uwsgi
Date: Sun, 20 Dec 2020 23:56:20 +0000
Message-ID: <97536.rc546455133@nixpkgs.nixlore.dev>
In-Reply-To: <97536.patch.e189177c26a5@nixpkgs.nixlore.dev>
References: <97536@nixpkgs.nixlore.dev> <97536.patch.e189177c26a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97536#discussion_r546455133
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/uwsgi/default.nix b/pkgs/servers/uwsgi/default.nix
> @@ -61,6 +65,8 @@ stdenv.mkDerivation rec {
>      sha256 = "0256v72b7zr6ds4srpaawk1px3bp0djdwm239w3wrxpw7dzk1gjn";
>    };
>  
> +  patches = [ ./0001-no-ext-session-php_session.h-on-NixOS.patch ./0002-additional-php-ldflags.patch ];

Can you break this line? It's to make the diff easier to read in the future.
Also, I would remove the number prefixes.
