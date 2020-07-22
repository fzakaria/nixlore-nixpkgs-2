From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update friture to master branch, add necessary python packages
Date: Wed, 22 Jul 2020 13:51:25 +0000
Message-ID: <93543.rc458807419@nixpkgs.nixlore.dev>
In-Reply-To: <93543.patch.7b297662e344@nixpkgs.nixlore.dev>
References: <93543@nixpkgs.nixlore.dev> <93543.patch.7b297662e344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93543#discussion_r458807419
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/friture/default.nix b/pkgs/applications/audio/friture/default.nix
> @@ -1,33 +1,35 @@
> [...]
> +{ lib, fetchFromGitHub, fetchpatch, python3Packages, wrapQtAppsHook }:
>  
>  let
>    py = python3Packages;
>  in py.buildPythonApplication rec {
>    pname = "friture";
> -  version = "0.37";
> +  version = "unstable";

current convention is 
```suggestion
  version = "unstable-YYYY-MM-DD";
```
Where the date is that of the commit
