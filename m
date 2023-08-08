From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] u2ps: init at 1.2
Date: Tue, 08 Aug 2023 21:14:35 +0000
Message-ID: <248008.rc1287696373@nixpkgs.nixlore.dev>
In-Reply-To: <248008.rc1287690568@nixpkgs.nixlore.dev>
References: <248008@nixpkgs.nixlore.dev> <248008.rc1287690568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248008#discussion_r1287696373
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/u2ps/default.nix b/pkgs/tools/text/u2ps/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, ghostscript_headless
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "u2ps";
> +  version = "1.2";
> +
> +  src = fetchurl {

Done.
