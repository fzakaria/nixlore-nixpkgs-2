From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache_datasketches: init at 1.6.0
Date: Fri, 02 Jun 2023 09:25:33 +0000
Message-ID: <234987.rc1214140256@nixpkgs.nixlore.dev>
In-Reply-To: <234987.patch.aafe0f4314ae@nixpkgs.nixlore.dev>
References: <234987@nixpkgs.nixlore.dev> <234987.patch.aafe0f4314ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234987#discussion_r1214140256
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/apache_datasketches.nix b/pkgs/servers/sql/postgresql/ext/apache_datasketches.nix
> @@ -0,0 +1,72 @@
> +{ stdenv, lib, fetchFromGitHub, gcc, postgresql, boost182, nixosTests }:
> +
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "apache_datasketches";

The `pname` in the derivation doesn't match the title in the PR, this is why tests are not triggered. This needs to be fixed as well.
