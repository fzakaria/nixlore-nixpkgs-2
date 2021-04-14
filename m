From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.wayland: init at 0.2
Date: Wed, 14 Apr 2021 17:54:10 +0000
Message-ID: <119429.rc613457637@nixpkgs.nixlore.dev>
In-Reply-To: <119429.patch.fe0c35ba89c2@nixpkgs.nixlore.dev>
References: <119429@nixpkgs.nixlore.dev> <119429.patch.fe0c35ba89c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119429#discussion_r613457637
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/wayland/default.nix b/pkgs/development/ocaml-modules/wayland/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +buildDunePackage rec {
> +  pname = "wayland";
> +  version = "0.2";
> +
> +  useDune2 = true;
> +
> +  src = fetchurl {

OOI why this vs fetchFromGitHub?
