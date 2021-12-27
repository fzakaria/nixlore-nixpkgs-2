From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webp-pixbuf-loader: init at 0.0.3
Date: Mon, 27 Dec 2021 04:08:54 +0000
Message-ID: <152312.rc775329134@nixpkgs.nixlore.dev>
In-Reply-To: <152312.patch.6f0689ddca3b@nixpkgs.nixlore.dev>
References: <152312@nixpkgs.nixlore.dev> <152312.patch.6f0689ddca3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152312#discussion_r775329134
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webp-pixbuf-loader/default.nix b/pkgs/development/libraries/webp-pixbuf-loader/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +in stdenv.mkDerivation {
> +  pname = "webp-pixbuf-loader";
> +  version = "0.0.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "aruiz";
> +    repo = "webp-pixbuf-loader";
> +    rev = "ffddc060497ee11d6cc573dae01a528b357b91ec";

Why are you not using the git tag?
