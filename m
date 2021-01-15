From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Fri, 15 Jan 2021 21:07:17 +0000
Message-ID: <108562.rc558592884@nixpkgs.nixlore.dev>
In-Reply-To: <108562.patch.64bacd1be6e9@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.patch.64bacd1be6e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r558592884
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/octave-modules/zeromq/default.nix b/pkgs/development/octave-modules/zeromq/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +}:
> +
> +buildOctavePackage rec {
> +  pname = "zeromq";
> +  version = "1.5.2";
> +
> +  src = fetchurl {
> +    url = "https://octave.sourceforge.io/download.php?package=${pname}-${version}.tar.gz";

Did you try using mirror://sourceforge instead?
