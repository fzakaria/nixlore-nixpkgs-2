From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.horizon-eda: init at 2.5.0
Date: Tue, 03 Oct 2023 15:40:03 +0000
Message-ID: <250633.rc1344321566@nixpkgs.nixlore.dev>
In-Reply-To: <250633.patch.4c6208810136@nixpkgs.nixlore.dev>
References: <250633@nixpkgs.nixlore.dev> <250633.patch.4c6208810136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250633#discussion_r1344321566
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/horizon-eda/default.nix b/pkgs/development/python-modules/horizon-eda/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +let
> +  base = callPackage ../../../applications/science/electronics/horizon-eda/base.nix { };
> +in
> +buildPythonPackage {
> +  inherit (base) pname version src meta CASROOT;
> +
> +  format = "other";

```suggestion
  pyproject = false;
```
