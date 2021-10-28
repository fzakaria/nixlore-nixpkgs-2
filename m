From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.piaf: init 0.1.0
Date: Thu, 28 Oct 2021 07:52:12 +0000
Message-ID: <143129.rc738111429@nixpkgs.nixlore.dev>
In-Reply-To: <143129.rc738051202@nixpkgs.nixlore.dev>
References: <143129@nixpkgs.nixlore.dev> <143129.rc738051202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143129#discussion_r738111429
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/gluten/generic.nix b/pkgs/development/ocaml-modules/gluten/generic.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +args:
> +
> +buildDunePackage (rec {
> +  version = "0.2.1";
> +
> +  src = fetchzip {
> +    url = "https://github.com/anmonteiro/gluten/releases/download/${version}/gluten-${version}.tbz";

No. `fetchFromGitHub` is definitely wrong here.
