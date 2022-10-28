From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rnote, poppler: update
Date: Fri, 28 Oct 2022 06:05:43 +0000
Message-ID: <194232.rc1007672121@nixpkgs.nixlore.dev>
In-Reply-To: <194232.patch.085e1f9e3f1c@nixpkgs.nixlore.dev>
References: <194232@nixpkgs.nixlore.dev> <194232.patch.085e1f9e3f1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194232#discussion_r1007672121
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
> @@ -78,6 +79,12 @@ stdenv.mkDerivation rec {
>        # e.g., those from the "Effects" menu.
>        python3 = "${python3Env}/bin/python";
>      })
> +    # Use the patch from the Arch Linux package repository to support
> +    # Poppler 22.09.0.

```suggestion
```
This information is already provided by the URL.
