From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.vlq: init at 0.2.1
Date: Thu, 26 Aug 2021 07:47:28 +0000
Message-ID: <135687.rc696378715@nixpkgs.nixlore.dev>
In-Reply-To: <135687.patch.91a55816dda6@nixpkgs.nixlore.dev>
References: <135687@nixpkgs.nixlore.dev> <135687.patch.91a55816dda6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135687#discussion_r696378715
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

You can use `fetchurl` to download the source from that URL: https://github.com/flowtype/ocaml-vlq/releases/download/v0.2.1/vlq-v0.2.1.tbz
