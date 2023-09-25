From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocolor: init at 1.3.1
Date: Mon, 25 Sep 2023 17:11:33 +0000
Message-ID: <257290.rc1336177303@nixpkgs.nixlore.dev>
In-Reply-To: <257290.patch.d45031f90945@nixpkgs.nixlore.dev>
References: <257290@nixpkgs.nixlore.dev> <257290.patch.d45031f90945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257290#discussion_r1336177303
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocolor/default.nix b/pkgs/development/ocaml-modules/ocolor/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +buildDunePackage rec {
> +  pname = "ocolor";
> +  version = "1.3.1";
> +
> +  minimalOCamlVersion = "4.02";
> +
> +  src = fetchurl {

Please use `fetchzip` or `fetchFromGitHub`.
