From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trino-cli: init at 387
Date: Fri, 24 Jun 2022 12:52:11 +0000
Message-ID: <178753.rc906032389@nixpkgs.nixlore.dev>
In-Reply-To: <178753.patch.f66f16c103d7@nixpkgs.nixlore.dev>
References: <178753@nixpkgs.nixlore.dev> <178753.patch.f66f16c103d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178753#discussion_r906032389
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/trino-cli/default.nix b/pkgs/development/tools/database/trino-cli/default.nix
> @@ -0,0 +1,36 @@
> +{ lib, stdenv, fetchurl, jre, makeWrapper }:
> +
> +stdenv.mkDerivation rec {
> +  version = "387";

pname goes first, and after that is version
