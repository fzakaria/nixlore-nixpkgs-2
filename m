From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.unisim_archisec: init at 0.0.5
Date: Wed, 19 Apr 2023 23:06:21 +0000
Message-ID: <227112.rc1171930616@nixpkgs.nixlore.dev>
In-Reply-To: <227112.patch.e620f4b1a40e@nixpkgs.nixlore.dev>
References: <227112@nixpkgs.nixlore.dev> <227112.patch.e620f4b1a40e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227112#discussion_r1171930616
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/unisim_archisec/default.nix b/pkgs/development/ocaml-modules/unisim_archisec/default.nix
> @@ -0,0 +1,21 @@
> +{ lib, buildDunePackage }:
> +
> +buildDunePackage rec {
> +  pname = "unisim_archisec";
> +  version = "0.0.5";
> +
> +  src = fetchTarball {

```suggestion
  src = fetchurl {
```
