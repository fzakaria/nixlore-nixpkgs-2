From: "eigengrau" <eigengrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sgrep: init at 1.94a
Date: Tue, 12 Jul 2022 06:43:48 +0000
Message-ID: <180874.rc918602803@nixpkgs.nixlore.dev>
In-Reply-To: <180874.rc917557505@nixpkgs.nixlore.dev>
References: <180874@nixpkgs.nixlore.dev> <180874.rc917557505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180874#discussion_r918602803
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/sgrep/default.nix b/pkgs/tools/text/sgrep/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +let
> +  sgrep = stdenv.mkDerivation rec {
> +    pname = "sgrep";
> +    version = "1.94a";
> +
> +    src = fetchurl {
> +      url =
> +        "https://www.cs.helsinki.fi/pub/Software/Local/Sgrep/sgrep-${version}.tar.gz";

Applied (editor was configured with nixfmt, not nixpkgs-fmt).
