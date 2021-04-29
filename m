From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opusfile: fix windows compilation
Date: Thu, 29 Apr 2021 23:50:04 +0000
Message-ID: <120912.rc623497361@nixpkgs.nixlore.dev>
In-Reply-To: <120912.patch.e1b933ccdc67@nixpkgs.nixlore.dev>
References: <120912@nixpkgs.nixlore.dev> <120912.patch.e1b933ccdc67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120912#discussion_r623497361
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/opusfile/default.nix b/pkgs/applications/audio/opusfile/default.nix
> @@ -1,23 +1,27 @@
> [...]
>  
>  stdenv.mkDerivation rec {
> -  name = "opusfile-0.12";
> +  pname = "opusfile";
> +  version = "0.12";
>    src = fetchurl {
> -    url = "http://downloads.xiph.org/releases/opus/${name}.tar.gz";
> +    url = "http://downloads.xiph.org/releases/opus/${pname}-${version}.tar.gz";

```suggestion
    url = "http://downloads.xiph.org/releases/opus/opusfile-${version}.tar.gz";
```
