From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.relation-algebra: init
Date: Mon, 10 May 2021 13:24:38 +0000
Message-ID: <122362.rc629355792@nixpkgs.nixlore.dev>
In-Reply-To: <122362.patch.b140a82996bf@nixpkgs.nixlore.dev>
References: <122362@nixpkgs.nixlore.dev> <122362.patch.b140a82996bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122362#discussion_r629355792
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/aac-tactics/default.nix b/pkgs/development/coq-modules/aac-tactics/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +with lib;
> +
> +mkCoqDerivation {
> +  pname = "aac-tactics";
> +
> +  releaseRev = v: "v${v}";
> +
> +  release."8.13.0".sha256 = "sha256-XdO8agoJmNXPv8Ho+KTlLCB4oRlQsb0w06aM9M16ZBU=";

> hash mismatch in fixed-output derivation '/nix/store/9ds4g7qk21xvdlc34f7k29qkiz4rahnd-source':
  wanted: sha256:05b4gb6z9356scqbvcah36hph81cwnjgis61pz7xb60919mbrlsx
  got:    sha256:0dk1lwcmb0rbrfr42fq59v7jfghhrb3lbsw94isrw2xkh9rwq29h
