From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] marktext: 0.16.3 -> 0.17.1
Date: Fri, 11 Mar 2022 16:31:29 +0000
Message-ID: <163609.rc824879232@nixpkgs.nixlore.dev>
In-Reply-To: <163609.patch.b7819b437917@nixpkgs.nixlore.dev>
References: <163609@nixpkgs.nixlore.dev> <163609.patch.b7819b437917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163609#discussion_r824879232
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/marktext/default.nix b/pkgs/applications/misc/marktext/default.nix
> @@ -2,12 +2,12 @@
> [...]
> -  version = "v0.16.3";
> +  version = "v0.17.1";
>    name = "${pname}-${version}-binary";
>  
>    src = fetchurl {
>      url = "https://github.com/marktext/marktext/releases/download/${version}/marktext-x86_64.AppImage";
> -    sha256 = "0s93c79vy2vsi7b6xq4hvsvjjad8bdkhl1q135vp98zmbf7bvm9b";
> +    sha256 = "2e2555113e37df830ba3958efcccce7020907b12fd4162368cfd906aeda630b7";

base64?
