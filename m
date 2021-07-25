From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] servers: replace name with pname&version
Date: Sun, 25 Jul 2021 23:20:06 +0000
Message-ID: <131523.rc676216496@nixpkgs.nixlore.dev>
In-Reply-To: <131523.patch.a56d117bdbff@nixpkgs.nixlore.dev>
References: <131523@nixpkgs.nixlore.dev> <131523.patch.a56d117bdbff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131523#discussion_r676216496
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_fastcgi/default.nix b/pkgs/servers/http/apache-modules/mod_fastcgi/default.nix
> @@ -1,23 +1,20 @@
> [...]
> +  version = "2.4.7.1";
>  
>    src = fetchurl {
>      url = "https://github.com/FastCGI-Archives/mod_fastcgi/archive/${version}.tar.gz";
>      sha256 = "12g6vcfl9jl8rqf8lzrkdxg2ngca310d3d6an563xqcgrkp8ga55";
>    };
>  
> +  apache-24-patch = fetchurl {

Please move that back into the let in.
