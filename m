From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml-hidapi: init at 1.1.1
Date: Sun, 23 Aug 2020 06:46:37 +0000
Message-ID: <96049.rc475179893@nixpkgs.nixlore.dev>
In-Reply-To: <96049.r472985064@nixpkgs.nixlore.dev>
References: <96049@nixpkgs.nixlore.dev> <96049.r472985064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96049#discussion_r475179893
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-hidapi/default.nix b/pkgs/development/ocaml-modules/ocaml-hidapi/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +, bigstring, hidapi,
> +}:
> +
> +buildDunePackage rec {
> +  pname = "hidapi";
> +  version = "1.1.1";
> +
> +  src = fetchFromGitHub {

Please use the release artifact from https://github.com/vbmithr/ocaml-hidapi/releases/download/1.1.1/hidapi-1.1.1.tbz It contains in particular correct version information.
