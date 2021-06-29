From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] development: /s/name/pname&version/
Date: Tue, 29 Jun 2021 23:07:47 +0000
Message-ID: <126993.rc661021053@nixpkgs.nixlore.dev>
In-Reply-To: <126993.patch.3c12e95ad183@nixpkgs.nixlore.dev>
References: <126993@nixpkgs.nixlore.dev> <126993.patch.3c12e95ad183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126993#discussion_r661021053
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/jam/default.nix b/pkgs/development/tools/build-managers/jam/default.nix
> @@ -1,10 +1,11 @@
>  { lib, stdenv, fetchurl, bison }:
>  
>  stdenv.mkDerivation rec {
> -  name = "jam-2.6.1";
> +  pname = "jam-2.6.1";
> +  version = "jam-2.6.1";

```suggestion
  pname = "jam";
  version = "2.6.1";
```
