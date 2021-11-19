From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marktext: 0.16.2 -> 0.16.3
Date: Fri, 19 Nov 2021 16:06:43 +0000
Message-ID: <145754.rc753327866@nixpkgs.nixlore.dev>
In-Reply-To: <145754.rc749498921@nixpkgs.nixlore.dev>
References: <145754@nixpkgs.nixlore.dev> <145754.rc749498921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145754#discussion_r753327866
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/marktext/default.nix b/pkgs/applications/misc/marktext/default.nix
> @@ -2,16 +2,21 @@
>  
>  let
>    pname = "marktext";
> -  version = "v0.16.2";
> -in
> -appimageTools.wrapType2 rec {
> +  version = "v0.16.3";
>    name = "${pname}-${version}-binary";

> that breaks backporting

yeah, probably
