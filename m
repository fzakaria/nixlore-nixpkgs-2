From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ocamlPackages.resto: init at 0.6.1
Date: Sun, 11 Jul 2021 07:51:28 +0000
Message-ID: <129522.rc667439430@nixpkgs.nixlore.dev>
In-Reply-To: <129522.patch.22e70af7e850@nixpkgs.nixlore.dev>
References: <129522@nixpkgs.nixlore.dev> <129522.patch.22e70af7e850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129522#discussion_r667439430
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/resto/acl.nix b/pkgs/development/ocaml-modules/resto/acl.nix
> @@ -0,0 +1,11 @@
> +{ lib, buildDunePackage, resto, uri }:
> +
> +buildDunePackage {
> +  pname = "resto-acl";
> +  inherit (resto) src version meta useDune2 doCheck;
> +

```suggestion

    minimalOCamlVersion = "4.05";

```
