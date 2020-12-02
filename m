From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imgbrd-grabber: use pname instead of name; add meta
Date: Wed, 02 Dec 2020 00:57:56 +0000
Message-ID: <105616.rc533823573@nixpkgs.nixlore.dev>
In-Reply-To: <105616.patch.e9b758a63ee2@nixpkgs.nixlore.dev>
References: <105616@nixpkgs.nixlore.dev> <105616.patch.e9b758a63ee2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105616#discussion_r533823573
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/imgbrd-grabber/default.nix b/pkgs/applications/graphics/imgbrd-grabber/default.nix
> @@ -84,4 +84,11 @@ stdenv.mkDerivation rec {
>    '';
>  
>    sourceRoot = "source/src";
> +
> +  meta = with stdenv.lib; {
> +    description = "Very customizable imageboard/booru downloader with powerful filenaming features.";

```suggestion
    description = "Very customizable imageboard/booru downloader with powerful filenaming features";
```
