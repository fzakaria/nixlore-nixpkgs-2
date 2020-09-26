From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] freecad: 0.18.4 -> unstable-2020-09-25
Date: Sat, 26 Sep 2020 11:15:24 +0000
Message-ID: <98845.rc495446452@nixpkgs.nixlore.dev>
In-Reply-To: <98845.patch.22301b66cd7a@nixpkgs.nixlore.dev>
References: <98845@nixpkgs.nixlore.dev> <98845.patch.22301b66cd7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98845#discussion_r495446452
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/freecad/default.nix b/pkgs/applications/graphics/freecad/default.nix
> @@ -9,13 +9,13 @@ let
>    pythonPackages = python3Packages;
>  in mkDerivation rec {
>    pname = "freecad";
> -  version = "0.18.4";
> +  version = "unstable-2020-09-25";

Version must start with a digit, "unstable" should be part of pname: https://nixos.org/manual/nixpkgs/stable/#sec-package-naming
