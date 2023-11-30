From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] contour: 0.3.1.200 -> 0.3.12.262
Date: Thu, 30 Nov 2023 22:56:34 +0000
Message-ID: <238711.rc1411384749@nixpkgs.nixlore.dev>
In-Reply-To: <238711.patch.8f5dd15a66d2@nixpkgs.nixlore.dev>
References: <238711@nixpkgs.nixlore.dev> <238711.patch.8f5dd15a66d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238711#discussion_r1411384749
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libunicode/default.nix b/pkgs/development/libraries/libunicode/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  ucd-src = fetchzip {
> +    url = "https://www.unicode.org/Public/${ucd-version}/ucd/UCD.zip";
> +    hash = "sha256-jj6bX46VcnH7vpc9GwM9gArG+hSPbOGL6E4SaVd0s60=";
> +    stripRoot = false;
> +  };
> +in stdenv.mkDerivation (final: {
> +  pname = "libunicode";
> +  version = "unstable-2023-03-05";

0.4.0 is out
