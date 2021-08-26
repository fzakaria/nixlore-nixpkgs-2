From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.vlq: init at 0.2.1
Date: Thu, 26 Aug 2021 11:28:27 +0000
Message-ID: <135687.rc696540041@nixpkgs.nixlore.dev>
In-Reply-To: <135687.rc696378715@nixpkgs.nixlore.dev>
References: <135687@nixpkgs.nixlore.dev> <135687.rc696378715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135687#discussion_r696540041
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/vlq/default.nix b/pkgs/development/ocaml-modules/vlq/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +, dune-configurator
> +}:
> +
> +buildDunePackage rec {
> +  pname = "vlq";
> +  version = "0.2.1";
> +
> +  src = fetchFromGitHub {

You’re welcome. A minor issue is that `fetchurl` does not have a `meta` attribute: please also fix the `meta.homepage` of your derivation.
