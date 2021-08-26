From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.vlq: init at 0.2.1
Date: Thu, 26 Aug 2021 08:09:21 +0000
Message-ID: <135687.rc696395321@nixpkgs.nixlore.dev>
In-Reply-To: <135687.rc696378715@nixpkgs.nixlore.dev>
References: <135687@nixpkgs.nixlore.dev> <135687.rc696378715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135687#discussion_r696395321
X-GitHub-Login: nomeata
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

I cargo-culted from another ocaml module. Is there documentation on which fetch function is preferred when?
