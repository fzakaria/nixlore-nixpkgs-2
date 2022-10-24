From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Move most ocamlPackages to cmdLiner_1_1
Date: Mon, 24 Oct 2022 01:08:00 +0000
Message-ID: <184394.rc1002810366@nixpkgs.nixlore.dev>
In-Reply-To: <184394.patch.3314b0398ae6@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev> <184394.patch.3314b0398ae6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394#discussion_r1002810366
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/index/default.nix b/pkgs/development/ocaml-modules/index/default.nix
> @@ -10,7 +10,7 @@ buildDunePackage rec {
>  
>    src = fetchurl {
>      url = "https://github.com/mirage/index/releases/download/${version}/index-${version}.tbz";
> -    sha256 = "sha256-rPwNzqkWqDak2mDTDIBqIvachY1vfOIzFmwaXjZea+4=";
> +    sha256 = "1vkbbqv5w6kc2qry4z3gin2rrxi2da00rlv0vaj3da0nm770vz5c";

Hash changed without version 🤔. Can you put in another PR ?
