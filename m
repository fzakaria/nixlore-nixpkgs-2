From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Fri, 25 Aug 2023 17:43:38 +0000
Message-ID: <249464.rc1305963779@nixpkgs.nixlore.dev>
In-Reply-To: <249464@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#discussion_r1305963779
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kikit/default.nix b/pkgs/development/python-modules/kikit/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  solidpython = callPackage ./solidpython { };
> +
> +  # https://github.com/yaqwsx/KiKit/issues/574
> +  # copy-pasted from nixpkgs#8d8e62e74f511160a599471549a98bc9e4f4818d
> +  shapely = callPackage ./shapely { };
> +in
> +buildPythonPackage rec {
> +  pname = lib.toLower properCaseName;

```suggestion
  pname = "kikit";
```
