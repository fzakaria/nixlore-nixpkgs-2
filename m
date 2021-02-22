From: "maxhbr" <maxhbr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeplane: init at 1.8.11
Date: Mon, 22 Feb 2021 06:23:24 +0000
Message-ID: <113935.rc580007962@nixpkgs.nixlore.dev>
In-Reply-To: <113935.rc579903887@nixpkgs.nixlore.dev>
References: <113935@nixpkgs.nixlore.dev> <113935.rc579903887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113935#discussion_r580007962
X-GitHub-Login: maxhbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/freeplane/default.nix b/pkgs/applications/misc/freeplane/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  version = "1.8.11";
> +  pname = "freeplane";
> +
> +  src = fetchurl {
> +    url =
> +      "https://sourceforge.net/projects/freeplane/files/freeplane%20stable/freeplane_bin-${version}.zip/download";

This change ~~is~~was forced by `nixfmt`
