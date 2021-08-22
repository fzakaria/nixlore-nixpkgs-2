From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meh: 2015-04-11 -> 2018-10-22
Date: Sun, 22 Aug 2021 16:22:56 +0000
Message-ID: <135299.rc693525097@nixpkgs.nixlore.dev>
In-Reply-To: <135299.patch.c001fff576f6@nixpkgs.nixlore.dev>
References: <135299@nixpkgs.nixlore.dev> <135299.patch.c001fff576f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135299#discussion_r693525097
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/meh/default.nix b/pkgs/applications/graphics/meh/default.nix
> @@ -1,18 +1,16 @@
>  { lib, stdenv, fetchFromGitHub, libX11, libXext, libjpeg, libpng, giflib }:
>  
>  stdenv.mkDerivation {
> -  name = "meh-unstable-2015-04-11";
> +  name = "meh-unstable-2018-10-22";

```suggestion
  pname = "meh";
  version = "unstable-2018-10-22";
```
