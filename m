From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk-theme-framework: init at 0.2.3
Date: Fri, 19 Nov 2021 21:39:38 +0000
Message-ID: <143317.rc753548342@nixpkgs.nixlore.dev>
In-Reply-To: <143317.patch.2dc8d0672319@nixpkgs.nixlore.dev>
References: <143317@nixpkgs.nixlore.dev> <143317.patch.2dc8d0672319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143317#discussion_r753548342
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/gtk-theme-framework/default.nix b/pkgs/data/themes/gtk-theme-framework/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace main.sh \
> +      --replace "#!/usr/bin/env bash" "#!/bin/sh"
> +
> +    substituteInPlace scripts/install.sh \
> +      --replace "#!/usr/bin/env bash" "#!/bin/sh"

Why is this no using patchShebang? If this is desired a comment would be nice.
