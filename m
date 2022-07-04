From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] qt4: remove
Date: Mon, 04 Jul 2022 19:34:14 +0000
Message-ID: <174634.rc913241402@nixpkgs.nixlore.dev>
In-Reply-To: <174634@nixpkgs.nixlore.dev>
References: <174634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174634#discussion_r913241402
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/qucs-s/default.nix b/pkgs/applications/science/electronics/qucs-s/default.nix
> @@ -1,28 +1,26 @@
> [...]
>  ngspice, wrapGAppsHook,
>  kernels ? [ ngspice ] }:
>  
> -stdenv.mkDerivation rec {
> +mkDerivation rec {
>    pname = "qucs-s";
> -  version = "0.0.22";
> +  version = "0.0.23";

```suggestion
  version = "0.0.24";
```
