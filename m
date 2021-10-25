From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-manual: init at 5.14.14
Date: Mon, 25 Oct 2021 08:27:08 +0000
Message-ID: <139672.rc735369112@nixpkgs.nixlore.dev>
In-Reply-To: <139672.patch.fb4c3dec25de@nixpkgs.nixlore.dev>
References: <139672@nixpkgs.nixlore.dev> <139672.patch.fb4c3dec25de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139672#discussion_r735369112
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/documentation/linux-manual/default.nix b/pkgs/data/documentation/linux-manual/default.nix
> @@ -0,0 +1,39 @@
> +{ lib, stdenv, fetchurl, perl, linuxPackages_latest }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "linux-manual";
> +  inherit (linuxPackages_latest.kernel) version src;
> +  nativeBuildInputs = [ perl ];

```suggestion
  inherit (linuxPackages_latest.kernel) version src;

  nativeBuildInputs = [ perl ];
```
