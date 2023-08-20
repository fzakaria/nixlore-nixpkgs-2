From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich-cli: use buildNpmPackage
Date: Sun, 20 Aug 2023 21:48:38 +0000
Message-ID: <250280.rc1299439747@nixpkgs.nixlore.dev>
In-Reply-To: <250280.patch.d0aa935f90df@nixpkgs.nixlore.dev>
References: <250280@nixpkgs.nixlore.dev> <250280.patch.d0aa935f90df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250280#discussion_r1299439747
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/immich-cli/default.nix b/pkgs/tools/misc/immich-cli/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    hash = "sha256-BpJNssNTJZASH5VTgTNJ0ILj0XucWvyn3Y7hQdfCEGQ=";
> +  };
> +
> +  npmDepsHash = "sha256-GOYWPRAzV59iaX32I42dOOEv1niLiDIPagzQ/QBBbKc=";
> +
> +  meta = {
> +    description = "CLI utilities for Immich to help upload images and videos";
> +    homepage = "https://github.com/immich-app/CLI";

```suggestion
    homepage = "https://github.com/immich-app/CLI";
    changelog = "https://github.com/immich-app/CLI/releases/tag/v${version}"
```
