From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.yaml: 3.0.0 -> 3.1.0
Date: Wed, 06 Jul 2022 04:43:42 +0000
Message-ID: <180139.rc914408946@nixpkgs.nixlore.dev>
In-Reply-To: <180139.patch.24de1b981734@nixpkgs.nixlore.dev>
References: <180139@nixpkgs.nixlore.dev> <180139.patch.24de1b981734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180139#discussion_r914408946
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/yaml/default.nix b/pkgs/development/ocaml-modules/yaml/default.nix
> @@ -1,24 +1,24 @@
>  { lib, fetchurl, buildDunePackage, ocaml

```suggestion
{ lib, fetchurl, buildDunePackage
```
