From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mod_fastcgi: fix broken package
Date: Sun, 02 Jan 2022 20:20:13 +0000
Message-ID: <153086.rc777250126@nixpkgs.nixlore.dev>
In-Reply-To: <153086.patch.1d3eb3599dcc@nixpkgs.nixlore.dev>
References: <153086@nixpkgs.nixlore.dev> <153086.patch.1d3eb3599dcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153086#discussion_r777250126
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_fastcgi/default.nix b/pkgs/servers/http/apache-modules/mod_fastcgi/default.nix
> @@ -18,8 +18,6 @@ stdenv.mkDerivation rec {
>      hash = "sha256-ovir59kCjKkgbraX23nsmzlMzGdeNTyj3MQd8cgvLsg=";
>    };
>  
> -  patches = [ apache-24-patch ];

Please remove the definition of `apache-24-patch` in the above `let`.
