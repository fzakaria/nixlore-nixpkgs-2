From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bozohttpd: init
Date: Mon, 24 May 2021 02:01:57 +0000
Message-ID: <124210.rc637643374@nixpkgs.nixlore.dev>
In-Reply-To: <124210.rc637642370@nixpkgs.nixlore.dev>
References: <124210@nixpkgs.nixlore.dev> <124210.rc637642370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124210#discussion_r637643374
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/bozohttpd/default.nix b/pkgs/servers/http/bozohttpd/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +  pname = "bozohttpd";
> +  version = "20210227";
> +
> +  # bozohttpd is developed in-tree in pkgsrc, canonical hashes can be found at:
> +  # http://cvsweb.netbsd.org/bsdweb.cgi/pkgsrc/www/bozohttpd/distinfo
> +  src = fetchurl {
> +    url = "http://www.eterna.com.au/${pname}/${pname}-${version}.tar.bz2";
> +    sha512 = "b838498626ffb7f7e84f31611e0e99aaa3af64bd9376e1a13ec16313c182eebfd9ea2c2d03904497239af723bf34a3d2202dac1f2d3e55f9fd076f6d45ccfa33";

> canonical hashes can be found at: http://cvsweb.netbsd.org/bsdweb.cgi/pkgsrc/www/bozohttpd/distinfo

There is value in using upstream checksums as is.
