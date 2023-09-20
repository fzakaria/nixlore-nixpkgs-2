From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jaxtyping: 0.2.21 -> 0.2.22
Date: Wed, 20 Sep 2023 21:14:35 +0000
Message-ID: <256361.rc1332193522@nixpkgs.nixlore.dev>
In-Reply-To: <256361.rc1332189291@nixpkgs.nixlore.dev>
References: <256361@nixpkgs.nixlore.dev> <256361.rc1332189291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256361#discussion_r1332193522
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxtyping/default.nix b/pkgs/development/python-modules/jaxtyping/default.nix
> @@ -16,14 +16,14 @@
>  let
>    self = buildPythonPackage rec {
>      pname = "jaxtyping";
> -    version = "0.2.21";
> -    format = "pyproject";
> +    version = "0.2.22";
> +    pyproject = true;

From what I understood yes: https://github.com/NixOS/nixpkgs/issues/253154
