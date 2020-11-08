From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librdf_raptor2: add patch for CVE-2017-18926
Date: Sun, 08 Nov 2020 13:57:38 +0000
Message-ID: <103134.rc519406678@nixpkgs.nixlore.dev>
In-Reply-To: <103134.rc519406167@nixpkgs.nixlore.dev>
References: <103134@nixpkgs.nixlore.dev> <103134.rc519406167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103134#discussion_r519406678
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librdf/raptor2.nix b/pkgs/development/libraries/librdf/raptor2.nix
> @@ -1,13 +1,22 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "raptor2-2.0.15";
> +  pname = "raptor2";
> +  version = "2.0.15";
>  
>    src = fetchurl {
> -    url = "http://download.librdf.org/source/${name}.tar.gz";
> +    url = "http://download.librdf.org/source/${pname}.tar.gz";

Indeed.
