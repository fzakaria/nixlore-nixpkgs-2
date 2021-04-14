From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.wayland: init at 0.2
Date: Wed, 14 Apr 2021 18:55:14 +0000
Message-ID: <119429.rc613510054@nixpkgs.nixlore.dev>
In-Reply-To: <119429.rc613457637@nixpkgs.nixlore.dev>
References: <119429@nixpkgs.nixlore.dev> <119429.rc613457637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119429#discussion_r613510054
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

Yeah, I saw it was a release artifact, I was just kinda... weirded out by the release source being different from the source source. I guess autotools does weird stuff too, but blergh.
