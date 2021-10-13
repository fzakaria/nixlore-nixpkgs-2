From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] glibc: 2.33-108 -> 2.34-115
Date: Wed, 13 Oct 2021 16:59:21 +0000
Message-ID: <133431.rc728269428@nixpkgs.nixlore.dev>
In-Reply-To: <133431.rc728068662@nixpkgs.nixlore.dev>
References: <133431@nixpkgs.nixlore.dev> <133431.rc728068662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133431#discussion_r728269428
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/trafficserver/default.nix b/pkgs/servers/http/trafficserver/default.nix
> @@ -106,6 +107,8 @@ stdenv.mkDerivation rec {
>        tools/check-unused-dependencies
>  
>      substituteInPlace configure --replace '/usr/bin/file' '${file}/bin/file'
> +
> +    cp ${catch2}/include/catch2/catch.hpp tests/include/catch.hpp

https://github.com/NixOS/nixpkgs/pull/133431#discussion_r725994762
