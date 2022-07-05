From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tagainijisho: 1.0.3 -> 1.2.0
Date: Tue, 05 Jul 2022 12:58:08 +0000
Message-ID: <178739.rc913767931@nixpkgs.nixlore.dev>
In-Reply-To: <178739.patch.47f2d96f9955@nixpkgs.nixlore.dev>
References: <178739@nixpkgs.nixlore.dev> <178739.patch.47f2d96f9955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178739#discussion_r913767931
X-GitHub-Login: vbgl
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

Is there anything wrong with the released artifact at <https://github.com/Gnurou/tagainijisho/releases/download/1.2.0/tagainijisho-1.2.0.tar.gz>? It seems to already contain the third-party dictionaries.
