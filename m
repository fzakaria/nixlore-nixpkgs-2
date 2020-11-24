From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-subidy: init at 1.0.0
Date: Tue, 24 Nov 2020 15:25:39 +0000
Message-ID: <104772.rc529631568@nixpkgs.nixlore.dev>
In-Reply-To: <104772.patch.d86726aebf4b@nixpkgs.nixlore.dev>
References: <104772@nixpkgs.nixlore.dev> <104772.patch.d86726aebf4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104772#discussion_r529631568
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/subidy.nix b/pkgs/applications/audio/mopidy/subidy.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, fetchurl, pythonPackages, mopidy }:
> +
> +pythonPackages.buildPythonApplication rec {
> +  pname = "mopidy-subidy";
> +  version = "1.0.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/Prior99/${pname}/archive/${version}.tar.gz";

Please use fetchFromGitHub.
