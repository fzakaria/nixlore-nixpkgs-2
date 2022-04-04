From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argononed: init at unstable-2022-03-26
Date: Mon, 04 Apr 2022 11:14:34 +0000
Message-ID: <166988.rc841623621@nixpkgs.nixlore.dev>
In-Reply-To: <166988.rc841480701@nixpkgs.nixlore.dev>
References: <166988@nixpkgs.nixlore.dev> <166988.rc841480701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166988#discussion_r841623621
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/argononed/default.nix b/pkgs/misc/drivers/argononed/default.nix
> @@ -0,0 +1,42 @@
> +{ lib, stdenv, fetchFromGitLab, dtc, installShellFiles }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "argononed";
> +  version = "0.3.3";

Ah ok, now I understood what you meant with 0.3.4 parent commit.
