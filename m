From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.semver: init at 0.1.0
Date: Tue, 18 Oct 2022 10:04:16 +0000
Message-ID: <196364.rc997996485@nixpkgs.nixlore.dev>
In-Reply-To: <196364.rc997994091@nixpkgs.nixlore.dev>
References: <196364@nixpkgs.nixlore.dev> <196364.rc997994091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196364#discussion_r997996485
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/semver/default.nix b/pkgs/development/ocaml-modules/semver/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, fetchFromGitHub, buildOasisPackage }:
> +
> +buildOasisPackage rec {

So I'll revert to mkDerivation?
