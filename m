From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scientifica: init at 2.1
Date: Mon, 01 Feb 2021 14:49:34 +0000
Message-ID: <111569.rc567881664@nixpkgs.nixlore.dev>
In-Reply-To: <111569.patch.1b0a3444caa1@nixpkgs.nixlore.dev>
References: <111569@nixpkgs.nixlore.dev> <111569.patch.1b0a3444caa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111569#discussion_r567881664
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/scientifica/default.nix b/pkgs/data/fonts/scientifica/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "scientifica";
> +  version = "v2.1";
> +  
> +  src = fetchurl {
> +    url = "https://github.com/NerdyPepper/scientifica/releases/latest/download/${pname}-${version}.tar";

```suggestion
    url = "https://github.com/NerdyPepper/scientifica/releases/latest/download/${pname}-v${version}.tar";
```
