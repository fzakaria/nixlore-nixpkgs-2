From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] passage: init at 0.1.0
Date: Sat, 20 Mar 2021 01:49:00 +0000
Message-ID: <117000.rc598045121@nixpkgs.nixlore.dev>
In-Reply-To: <117000.patch.390c439443fe@nixpkgs.nixlore.dev>
References: <117000@nixpkgs.nixlore.dev> <117000.patch.390c439443fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117000#discussion_r598045121
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/passage/default.nix b/pkgs/tools/security/passage/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, rustPlatform, installShellFiles, asciidoctor, xorg, python3, passAlias ? false }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "passage";
> +  version = "0.1.0";
> +
> +  src = builtins.fetchGit {

Please use fetchFromSourcehut instead.
