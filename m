From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tools/{text/typesetting}: replace name with pname&version
Date: Mon, 02 Aug 2021 14:35:49 +0000
Message-ID: <131709.rc681025274@nixpkgs.nixlore.dev>
In-Reply-To: <131709.patch.1a69d54885d2@nixpkgs.nixlore.dev>
References: <131709@nixpkgs.nixlore.dev> <131709.patch.1a69d54885d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131709#discussion_r681025274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mpage/default.nix b/pkgs/tools/text/mpage/default.nix
> @@ -1,9 +1,11 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "mpage-2.5.7";
> +  pname = "mpage";
> +  version = "2.5.7";
> +
>    src = fetchurl {
> -    url = "http://www.mesa.nl/pub/mpage/${name}.tgz";
> +    url = "http://www.mesa.nl/pub/mpage/mpage-${version}.tgz";

```suggestion
    url = "https://www.mesa.nl/pub/mpage/mpage-${version}.tgz";
```
