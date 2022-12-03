From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lswt: init at 1.0.4
Date: Sat, 03 Dec 2022 07:35:04 +0000
Message-ID: <158529.rc1038744526@nixpkgs.nixlore.dev>
In-Reply-To: <158529.patch.8ef43c6cf9ad@nixpkgs.nixlore.dev>
References: <158529@nixpkgs.nixlore.dev> <158529.patch.8ef43c6cf9ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158529#discussion_r1038744526
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lswt/default.nix b/pkgs/applications/misc/lswt/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, stdenv, fetchFromSourcehut, nixos, wayland }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "lswt";
> +  version = "v1.0.4";

versions should not include `v` prefix (this does mean you will need to use `"v${version}"` below for `rev`)
```suggestion
  version = "1.0.4";
```
