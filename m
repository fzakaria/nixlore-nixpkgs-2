From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapGAppsHook: use makeBinaryWrapper
Date: Tue, 15 Mar 2022 18:49:27 +0000
Message-ID: <164163.rc827309509@nixpkgs.nixlore.dev>
In-Reply-To: <164163.patch.532ebf6b579e@nixpkgs.nixlore.dev>
References: <164163@nixpkgs.nixlore.dev> <164163.patch.532ebf6b579e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164163#discussion_r827309509
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook/tests/lib.nix b/pkgs/build-support/setup-hooks/wrap-gapps-hook/tests/lib.nix
> @@ -1,5 +1,6 @@
> -{ runCommand
> -}:
> +{ lib, runCommand }:
> +
> +with lib;

```suggestion
```
