From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] add ufetch-nixos package
Date: Mon, 06 Jul 2020 00:01:44 +0000
Message-ID: <91428.rc449933789@nixpkgs.nixlore.dev>
In-Reply-To: <91428.patch.5b0e5c956ceb@nixpkgs.nixlore.dev>
References: <91428@nixpkgs.nixlore.dev> <91428.patch.5b0e5c956ceb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91428#discussion_r449933789
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ufetch-nixos/default.nix b/pkgs/tools/misc/ufetch-nixos/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv }:
> +
> +stdenv.mkDerivation rec {
> +  name = "ufetch-nixos";
> +  src = ./ufetch-nixos;

Use `fetchFromGitLab` on the repository or `fetchurl` on `https://gitlab.com/jschx/ufetch/-/raw/v0.2/ufetch-nixos`.
