From: "wackbyte" <wackbyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imgbrd-grabber: 7.9.1 -> 7.10.0
Date: Sat, 17 Dec 2022 18:56:57 +0000
Message-ID: <206466.rc1051442938@nixpkgs.nixlore.dev>
In-Reply-To: <206466.rc1051438337@nixpkgs.nixlore.dev>
References: <206466@nixpkgs.nixlore.dev> <206466.rc1051438337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206466#discussion_r1051442938
X-GitHub-Login: wackbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/imgbrd-grabber/default.nix b/pkgs/applications/graphics/imgbrd-grabber/default.nix
> @@ -71,6 +71,10 @@ stdenv.mkDerivation rec {
>      sed "s|strict\": true|strict\": false|g" -i ./sites/tsconfig.json

I think so.
