From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: use stripped-down python27
Date: Mon, 12 Dec 2022 18:36:30 +0000
Message-ID: <205815.rc1046233302@nixpkgs.nixlore.dev>
In-Reply-To: <205815.patch.2e943fc06003@nixpkgs.nixlore.dev>
References: <205815@nixpkgs.nixlore.dev> <205815.patch.2e943fc06003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205815#discussion_r1046233302
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/default.nix b/pkgs/development/misc/resholve/default.nix
> @@ -1,19 +1,38 @@
> [...]
> +    libffi = null;
> +    rebuildBytecode = false;
> +    stripBytecode = true;
> +    strip2to3 = true;
> +    stripConfig = true;
> +    stripIdlelib = true;
> +    stripTests = true;
> +    enableOptimizations = false;

For those curious, this is bought from the `python3Minimal` derivation.
