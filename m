From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] friture: pin Python to 3.9
Date: Mon, 04 Jul 2022 10:59:21 +0000
Message-ID: <178854.rc912887924@nixpkgs.nixlore.dev>
In-Reply-To: <178854.patch.35278579b004@nixpkgs.nixlore.dev>
References: <178854@nixpkgs.nixlore.dev> <178854.patch.35278579b004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178854#discussion_r912887924
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/friture/default.nix b/pkgs/applications/audio/friture/default.nix
> @@ -1,7 +1,7 @@
> -{ lib, fetchFromGitHub, python3Packages, wrapQtAppsHook }:
> +{ lib, fetchFromGitHub, python39Packages, wrapQtAppsHook }:
>  
>  let
> -  py = python3Packages;
> +  py = python39Packages;

This kind of shorthanding should only be done when using python overwrites.

```suggestion
```
Please move the pin to top-level and remove the py aliasing.
