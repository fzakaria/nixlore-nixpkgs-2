From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.nbconvert: use mistune 2.x
Date: Wed, 17 Aug 2022 12:47:34 +0000
Message-ID: <186804.rc947887261@nixpkgs.nixlore.dev>
In-Reply-To: <186804.rc946216668@nixpkgs.nixlore.dev>
References: <186804@nixpkgs.nixlore.dev> <186804.rc946216668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186804#discussion_r947887261
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbconvert/default.nix b/pkgs/development/python-modules/nbconvert/default.nix
> @@ -30,10 +31,21 @@ buildPythonPackage rec {
>    # various exporter templates
>    patches = [
>      ./templates.patch
> +
> +    # Use mistune 2.x
> +    (fetchpatch {
> +      url = "https://github.com/jupyter/nbconvert/commit/e870d9a4a61432a65bee5466c5fa80c9ee28966e.patch";

Done.
