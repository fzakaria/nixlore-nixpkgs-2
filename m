From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ocamlPackages.resto: init at 0.6.1
Date: Wed, 14 Jul 2021 19:05:03 +0000
Message-ID: <129522.rc669878421@nixpkgs.nixlore.dev>
In-Reply-To: <129522.rc669627231@nixpkgs.nixlore.dev>
References: <129522@nixpkgs.nixlore.dev> <129522.rc669627231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129522#discussion_r669878421
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/resto/directory.nix b/pkgs/development/ocaml-modules/resto/directory.nix
> @@ -0,0 +1,12 @@
> [...]
> +
> +buildDunePackage {
> +  pname = "resto-directory";
> +  inherit (resto) src version meta useDune2 doCheck;
> +
> +  propagatedBuildInputs = [
> +    resto
> +    resto-json

I don’t think so: https://gitlab.com/nomadic-labs/resto/-/blob/v0.6.1/src/dune#L64
