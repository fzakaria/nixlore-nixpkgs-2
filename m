From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pan: fix build and format
Date: Sun, 27 Jun 2021 15:51:11 +0000
Message-ID: <128313.rc659341130@nixpkgs.nixlore.dev>
In-Reply-To: <128313.patch.efe2e4e8c2da@nixpkgs.nixlore.dev>
References: <128313@nixpkgs.nixlore.dev> <128313.patch.efe2e4e8c2da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128313#discussion_r659341130
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/newsreaders/pan/default.nix b/pkgs/applications/networking/newsreaders/pan/default.nix
> @@ -1,24 +1,40 @@
> [...]
> -stdenv.mkDerivation {
> +stdenv.mkDerivation rec {
>    pname = "pan";
> -  inherit version;
> +  version = "0.146";
>  
>    src = fetchurl {
>      url = "http://pan.rebelbase.com/download/releases/${version}/source/pan-${version}.tar.bz2";

```suggestion
    url = "https://pan.rebelbase.com/download/releases/${version}/source/pan-${version}.tar.bz2";
```
