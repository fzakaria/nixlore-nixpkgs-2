From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sip_5: init at 5.5.0
Date: Fri, 08 Jan 2021 11:35:32 +0000
Message-ID: <108041.rc553894247@nixpkgs.nixlore.dev>
In-Reply-To: <108041.rc553886191@nixpkgs.nixlore.dev>
References: <108041@nixpkgs.nixlore.dev> <108041.rc553886191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108041#discussion_r553894247
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sip5/default.nix b/pkgs/development/python-modules/sip5/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, fetchPypi, buildPythonPackage, packaging, toml }:
> +
> +buildPythonPackage rec {
> +  pname = "sip5";

Done, I also moved the nix expression to `sip/5.x.nix`.
