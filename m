From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncmpcpp: 0.8.2 -> 0.9.1
Date: Wed, 23 Dec 2020 20:00:31 +0000
Message-ID: <107480.rc548189543@nixpkgs.nixlore.dev>
In-Reply-To: <107480.patch.8123355e63fe@nixpkgs.nixlore.dev>
References: <107480@nixpkgs.nixlore.dev> <107480.patch.8123355e63fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107480#discussion_r548189543
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ncmpcpp/default.nix b/pkgs/applications/audio/ncmpcpp/default.nix
> @@ -12,11 +12,11 @@ assert taglibSupport -> (taglib != null);
> [...]
>    pname = "ncmpcpp";
> -  version = "0.8.2";
> +  version = "0.9.1";
>  
>    src = fetchurl {
> -    url = "https://ncmpcpp.rybczak.net/stable/${pname}-${version}.tar.bz2";
> -    sha256 = "0m0mjb049sl62vx13h9waavysa30mk0rphacksnvf94n13la62v5";
> +    url = "https://rybczak.net/ncmpcpp/stable/${pname}-${version}.tar.bz2";

Why are we not fetching from github?
