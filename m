From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tagainijisho: 1.0.3 -> 1.2.0
Date: Tue, 05 Jul 2022 13:38:17 +0000
Message-ID: <178739.rc913809353@nixpkgs.nixlore.dev>
In-Reply-To: <178739.rc913767931@nixpkgs.nixlore.dev>
References: <178739@nixpkgs.nixlore.dev> <178739.rc913767931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178739#discussion_r913809353
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/tagainijisho/default.nix b/pkgs/applications/office/tagainijisho/default.nix
> @@ -1,16 +1,45 @@
> [...]
> -  src = fetchurl {
> -    url = "https://github.com/Gnurou/tagainijisho/releases/download/${version}/tagainijisho-${version}.tar.gz";
> -    sha256 = "0kmg1940yiqfm4vpifyj680283ids4nsij9s750nrshwxiwwbqvg";
> +  src = fetchFromGitHub {
> +    owner = "Gnurou";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-EDGWpJ80xQ9436RPK7tQ3iY3eE1NfSuxEt40bZlMtoc=";

seems to work just fine, don't remember why I initially switched away from that, tbh
