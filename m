From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Mathematica: refactored
Date: Mon, 09 May 2022 09:37:53 +0000
Message-ID: <172136.rc867824775@nixpkgs.nixlore.dev>
In-Reply-To: <172136.patch.c5c42ef1f56a@nixpkgs.nixlore.dev>
References: <172136@nixpkgs.nixlore.dev> <172136.patch.c5c42ef1f56a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172136#discussion_r867824775
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/versions.nix b/pkgs/applications/science/math/mathematica/versions.nix
> @@ -0,0 +1,104 @@
> +{ lib, requireFile }:
> +
> +with lib;

```suggestion
```
Please use more local.
