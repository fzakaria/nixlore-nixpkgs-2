From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ditaa: convert to pname + version; cleanup
Date: Tue, 20 Jul 2021 15:06:11 +0000
Message-ID: <130758.rc673210563@nixpkgs.nixlore.dev>
In-Reply-To: <130758.patch.455b3e799781@nixpkgs.nixlore.dev>
References: <130758@nixpkgs.nixlore.dev> <130758.patch.455b3e799781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130758#discussion_r673210563
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/ditaa/default.nix b/pkgs/tools/graphics/ditaa/default.nix
> @@ -1,18 +1,18 @@
>  { lib, stdenv, fetchurl, jre }:
>  
> -stdenv.mkDerivation rec {
> -  name = "ditaa-0.11.0";
> +stdenv.mkDerivation rec rec {

Shouldn't it be

```suggestion
stdenv.mkDerivation rec {
```

as before?
