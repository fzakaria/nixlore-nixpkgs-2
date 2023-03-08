From: "FaustXVI" <FaustXVI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] python310Packages.manim-voiceover 0.3.0
Date: Wed, 08 Mar 2023 21:13:03 +0000
Message-ID: <217532.rc1130028577@nixpkgs.nixlore.dev>
In-Reply-To: <217532.rc1129328213@nixpkgs.nixlore.dev>
References: <217532@nixpkgs.nixlore.dev> <217532.rc1129328213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217532#discussion_r1130028577
X-GitHub-Login: FaustXVI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/svgelements/default.nix b/pkgs/development/python-modules/svgelements/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-Ic4y8YjXlo2gf1hdiBQcDNhjgEmmiBPWnH65QfoJ+tY=";
> +  };
> +
> +  propagatedBuildInputs = [ ];
> +

I'll rebase on master as soon as your PR is merged.
I shouldn't have any change in this file.
