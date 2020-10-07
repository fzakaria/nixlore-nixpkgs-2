From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rgxg: init at 0.1.2
Date: Wed, 07 Oct 2020 22:23:06 +0000
Message-ID: <99422.rc501343653@nixpkgs.nixlore.dev>
In-Reply-To: <99422.rc500621416@nixpkgs.nixlore.dev>
References: <99422@nixpkgs.nixlore.dev> <99422.rc500621416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99422#discussion_r501343653
X-GitHub-Login: doronbehar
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

Why did we switch to `fetchzip`?
