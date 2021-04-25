From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nheko: 0.8.1 -> 0.8.2
Date: Sun, 25 Apr 2021 16:38:14 +0000
Message-ID: <119962.rc619842520@nixpkgs.nixlore.dev>
In-Reply-To: <119962.patch.7d797a730390@nixpkgs.nixlore.dev>
References: <119962@nixpkgs.nixlore.dev> <119962.patch.7d797a730390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119962#discussion_r619842520
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lmdbxx/default.nix b/pkgs/development/libraries/lmdbxx/default.nix
> @@ -4,13 +4,13 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "lmdbxx";
> -  version = "0.9.14.0";
> +  version = "1.0.0";
>  
>    src = fetchFromGitHub {
> -    owner = "drycpp";
> +    owner = "hoytech";

The homepage url should be modified too (I can't comment on that line)
