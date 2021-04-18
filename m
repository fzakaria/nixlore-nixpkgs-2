From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.x509: 0.11.2 -> 0.12.0
Date: Sun, 18 Apr 2021 12:58:25 +0000
Message-ID: <119794.rc615396028@nixpkgs.nixlore.dev>
In-Reply-To: <119794.patch.b7bdd9bb4c5b@nixpkgs.nixlore.dev>
References: <119794@nixpkgs.nixlore.dev> <119794.patch.b7bdd9bb4c5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119794#discussion_r615396028
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/x509/default.nix b/pkgs/development/ocaml-modules/x509/default.nix
> @@ -1,32 +1,24 @@
>  { lib, fetchurl, buildDunePackage, fetchpatch

```suggestion
{ lib, fetchurl, buildDunePackage
```
