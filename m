From: "davegallant" <davegallant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authy: 1.9.0 -> 2.1.0
Date: Sat, 02 Apr 2022 22:33:34 +0000
Message-ID: <164446.rc841126689@nixpkgs.nixlore.dev>
In-Reply-To: <164446.rc840245716@nixpkgs.nixlore.dev>
References: <164446@nixpkgs.nixlore.dev> <164446.rc840245716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164446#discussion_r841126689
X-GitHub-Login: davegallant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/authy/default.nix b/pkgs/applications/misc/authy/default.nix
> @@ -11,8 +33,8 @@ in
>  
>  stdenv.mkDerivation rec {
>    pname = "authy";
> -  version = "1.9.0";
> -  rev = "7";
> +  version = "2.1.0";
> +  rev = "9"; # curl 'https://api.snapcraft.io/api/v1/snaps/search?q=authy' | jq

Ahh this is convenient. Will update.
