From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agdaPackages.generics: Init at 1.0.1
Date: Thu, 06 Jan 2022 19:27:05 +0000
Message-ID: <153757.rc779807378@nixpkgs.nixlore.dev>
In-Reply-To: <153757.rc779773028@nixpkgs.nixlore.dev>
References: <153757@nixpkgs.nixlore.dev> <153757.rc779773028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153757#discussion_r779807378
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/generics/default.nix b/pkgs/development/libraries/agda/generics/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, mkDerivation, fetchFromGitHub, standard-library }:
> +
> +mkDerivation rec {
> +  pname = "generics";
> +  version = "rc";

I think the usual thing is to put the github revision in the version in these cases
