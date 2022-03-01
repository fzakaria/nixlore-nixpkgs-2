From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.43.0 -> 1.47.0
Date: Tue, 01 Mar 2022 13:52:38 +0000
Message-ID: <162093.rc816786459@nixpkgs.nixlore.dev>
In-Reply-To: <162093.patch.32dbdc4388bf@nixpkgs.nixlore.dev>
References: <162093@nixpkgs.nixlore.dev> <162093.patch.32dbdc4388bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162093#discussion_r816786459
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nghttp2/default.nix b/pkgs/development/libraries/nghttp2/default.nix
> @@ -1,65 +1,72 @@
> [...]
>  
>  stdenv.mkDerivation rec {
>    pname = "nghttp2";
> -  version = "1.43.0";
> +  version = "1.47.0";
>  
>    src = fetchurl {
>      url = "https://github.com/${pname}/${pname}/releases/download/v${version}/${pname}-${version}.tar.bz2";

```suggestion
    url = "https://github.com/nghttp2/nghttp2/releases/download/v${version}/nghttp2-${version}.tar.bz2";
```
now you can click on the link.
