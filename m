From: "jordanisaacs" <jordanisaacs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volantes-cursors: init at 2022-08-27
Date: Sat, 11 Feb 2023 01:23:36 +0000
Message-ID: <210309.rc1103467738@nixpkgs.nixlore.dev>
In-Reply-To: <210309.rc1101857489@nixpkgs.nixlore.dev>
References: <210309@nixpkgs.nixlore.dev> <210309.rc1101857489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210309#discussion_r1103467738
X-GitHub-Login: jordanisaacs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/volantes-cursors/default.nix b/pkgs/data/icons/volantes-cursors/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, stdenv
> +, fetchFromGitHub
> +, inkscape
> +, xcursorgen
> +}:
> +stdenv.mkDerivation {
> +  pname = "volantes-cursors";
> +  version = "2022-08-27";

When there are no tags I've been told in the past to use the date of the commit. (And add -unstable if its unstable, but this package isn't unstable).
