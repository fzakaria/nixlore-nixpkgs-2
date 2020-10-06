From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rgxg: init at 0.1.2
Date: Tue, 06 Oct 2020 23:45:21 +0000
Message-ID: <99422.rc500656765@nixpkgs.nixlore.dev>
In-Reply-To: <99422.rc500621416@nixpkgs.nixlore.dev>
References: <99422@nixpkgs.nixlore.dev> <99422.rc500621416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99422#discussion_r500656765
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/rgxg/default.nix b/pkgs/tools/text/rgxg/default.nix
> @@ -0,0 +1,19 @@
> +{ stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "rgxg";
> +  version = "0.1.2";
> +
> +  # fetchFromGitHub does not work because of how its build ( and leaveDotGit is considered bad )

In this sense I would prefer `fetchzip`. At least it doesn't garble the hash sum.
But it doesn't matter here, it is working OK now.
