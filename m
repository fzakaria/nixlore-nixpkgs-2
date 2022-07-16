From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] sdrangel: 6.18.1 -> 6.20.3
Date: Sat, 16 Jul 2022 20:54:43 +0000
Message-ID: <169078.rc922720443@nixpkgs.nixlore.dev>
In-Reply-To: <169078.patch.e5afa3d46c35@nixpkgs.nixlore.dev>
References: <169078@nixpkgs.nixlore.dev> <169078.patch.e5afa3d46c35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169078#discussion_r922720443
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aptdec/default.nix b/pkgs/development/libraries/aptdec/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, stdenv, fetchFromGitHub, cmake, pkg-config
> +, libpng, libsndfile
> +} :
> +
> +stdenv.mkDerivation {
> +  pname = "aptdec";
> +  version = "20220518";

```suggestion
  version = "unstbale-2022-05-18";
```
