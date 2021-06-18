From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] less: 563 -> 581.2
Date: Fri, 18 Jun 2021 12:02:34 +0000
Message-ID: <127289.rc654374385@nixpkgs.nixlore.dev>
In-Reply-To: <127289.rc654311164@nixpkgs.nixlore.dev>
References: <127289@nixpkgs.nixlore.dev> <127289.rc654311164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127289#discussion_r654374385
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/less/default.nix b/pkgs/tools/misc/less/default.nix
> @@ -2,11 +2,11 @@
> [...]
>  
>    src = fetchurl {
>      url = "http://www.greenwoodsoftware.com/${pname}/${pname}-${version}.tar.gz";
> -    sha256 = "16lsvk88vwjwp5ax1wnll44wxwnzs8lb2fn90xx2si64kwmnsnyf";
> +    sha256 = "0fyqslvrasv19qjvqrwfwz2n7mnm93y61x9bcx09ga90mxyb8d6f";
>    };
>  
>    configureFlags = [ "--sysconfdir=/etc" ] # Look for ‘sysless’ in /etc.

Just to clarify here, it's a matter of switching http -> https
