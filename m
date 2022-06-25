From: "regadas" <regadas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trino-cli: init at 387
Date: Sat, 25 Jun 2022 06:35:58 +0000
Message-ID: <178753.rc906643645@nixpkgs.nixlore.dev>
In-Reply-To: <178753.rc906032389@nixpkgs.nixlore.dev>
References: <178753@nixpkgs.nixlore.dev> <178753.rc906032389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178753#discussion_r906643645
X-GitHub-Login: regadas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/trino-cli/default.nix b/pkgs/development/tools/database/trino-cli/default.nix
> @@ -0,0 +1,36 @@
> +{ lib, stdenv, fetchurl, jre, makeWrapper }:
> +
> +stdenv.mkDerivation rec {
> +  version = "387";

gotcha 👍 , are these guidelines documented somewhere?
