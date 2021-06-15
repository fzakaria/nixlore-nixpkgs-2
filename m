From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] applications/development: /s/name/pname&version/
Date: Tue, 15 Jun 2021 01:19:29 +0000
Message-ID: <126894.rc651378830@nixpkgs.nixlore.dev>
In-Reply-To: <126894.patch.6f04cd0e6967@nixpkgs.nixlore.dev>
References: <126894@nixpkgs.nixlore.dev> <126894.patch.6f04cd0e6967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126894#discussion_r651378830
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/makefile2graph/default.nix b/pkgs/development/tools/analysis/makefile2graph/default.nix
> @@ -1,11 +1,12 @@
>  { lib, stdenv, fetchFromGitHub, makeWrapper, bash, gnumake }:
>  
> -stdenv.mkDerivation {
> -  name = "makefile2graph-2018-01-03";
> +stdenv.mkDerivation rec {
> +  pname = "makefile2graph";
> +  version = "2018-01-03";

```suggestion
  version = "unstable-2018-01-03";
```
