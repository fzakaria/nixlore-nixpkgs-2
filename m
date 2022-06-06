From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.posix-time2: init at 2.0.0
Date: Mon, 06 Jun 2022 19:18:54 +0000
Message-ID: <176575.rc890468688@nixpkgs.nixlore.dev>
In-Reply-To: <176575.rc890447249@nixpkgs.nixlore.dev>
References: <176575@nixpkgs.nixlore.dev> <176575.rc890447249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176575#discussion_r890468688
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/posix/time2.nix b/pkgs/development/ocaml-modules/posix/time2.nix
> @@ -0,0 +1,16 @@
> +{ lib, buildDunePackage, posix-base, posix-types, unix-errno }:
> +
> +buildDunePackage {
> +  pname = "posix-time2";
> +
> +  inherit (posix-base) version src useDune2;

I figured it'd be natural to drop that whenever posix-base updates, but sure
