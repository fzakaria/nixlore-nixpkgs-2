From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.effdet: init at 0.4.1
Date: Sun, 09 Jul 2023 02:42:19 +0000
Message-ID: <242386.rc1257400431@nixpkgs.nixlore.dev>
In-Reply-To: <242386.patch.fa210270e88a@nixpkgs.nixlore.dev>
References: <242386@nixpkgs.nixlore.dev> <242386.patch.fa210270e88a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242386#discussion_r1257400431
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/effdet/default.nix b/pkgs/development/python-modules/effdet/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +in
> +buildPythonPackage {
> +  inherit pname version;
> +  format = "setuptools";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-rFWJ/TBKVlDCAZhrLvX44QwREJOnGxxJ+muIF3EIErU=";

Nit: At this point, I prefer `hash` instead of `sha256` for SRI hash values.
