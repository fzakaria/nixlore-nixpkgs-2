From: "StephenWithPH" <StephenWithPH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LAStools: init at 201003
Date: Tue, 10 Nov 2020 18:19:55 +0000
Message-ID: <103253.rc520773613@nixpkgs.nixlore.dev>
In-Reply-To: <103253.rc520415930@nixpkgs.nixlore.dev>
References: <103253@nixpkgs.nixlore.dev> <103253.rc520415930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103253#discussion_r520773613
X-GitHub-Login: StephenWithPH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/LAStools/default.nix b/pkgs/development/libraries/LAStools/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchFromGitHub, cmake }:
> +stdenv.mkDerivation rec {
> +
> +  version = "201003";
> +  name = "LAStools-${version}";

fixed in f93039565861622378b2de599df471bfb6db8d62
