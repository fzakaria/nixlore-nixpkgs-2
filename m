From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] treewide: fix cffi-related cross-compilation
Date: Wed, 27 Oct 2021 19:16:13 +0000
Message-ID: <142301.rc737772039@nixpkgs.nixlore.dev>
In-Reply-To: <142301.patch.de986b35fa9a@nixpkgs.nixlore.dev>
References: <142301@nixpkgs.nixlore.dev> <142301.patch.de986b35fa9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142301#discussion_r737772039
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/argon2_cffi/default.nix b/pkgs/development/python-modules/argon2_cffi/default.nix
> @@ -8,19 +8,25 @@
> [...]
>  , lib
> +, stdenv
>  }:
>  
>  buildPythonPackage rec {
>    pname = "argon2_cffi";
> -  version = "20.1.0";
> +  version = "21.1.0";

mention the version bump in the commit message as well.
