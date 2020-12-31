From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: refactor
Date: Thu, 31 Dec 2020 22:19:01 +0000
Message-ID: <105877.rc550699117@nixpkgs.nixlore.dev>
In-Reply-To: <105877.patch.90b7ca268557@nixpkgs.nixlore.dev>
References: <105877@nixpkgs.nixlore.dev> <105877.patch.90b7ca268557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105877#discussion_r550699117
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/Verdi/default.nix b/pkgs/development/coq-modules/Verdi/default.nix
> @@ -1,37 +1,19 @@
> -{ stdenv, fetchFromGitHub, coq, Cheerios, InfSeqExt, ssreflect }:
> +{ stdenv, lib, mkCoqDerivation, coq, Cheerios, InfSeqExt, ssreflect, version ? null }:

```suggestion
{ lib, mkCoqDerivation, coq, Cheerios, InfSeqExt, ssreflect, version ? null }:
```
