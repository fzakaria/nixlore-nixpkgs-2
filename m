From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agdaPackages.generic: init at v0.1
Date: Mon, 10 Aug 2020 14:19:36 +0000
Message-ID: <95059.rc467936718@nixpkgs.nixlore.dev>
In-Reply-To: <95059.rc467934240@nixpkgs.nixlore.dev>
References: <95059@nixpkgs.nixlore.dev> <95059.rc467934240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95059#discussion_r467936718
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/generic/default.nix b/pkgs/development/libraries/agda/generic/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, mkDerivation, fetchFromGitHub, standard-library }:
> +
> +mkDerivation rec {
> +  pname = "generic";

I am copying the name in the `*.agda-lib` file, which is what we have done for other libraries (e.g. `standard-library` vs `agda-stdlib`)
