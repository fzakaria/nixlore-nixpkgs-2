From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scilab-bin: add darwin support
Date: Tue, 13 Sep 2022 09:09:16 +0000
Message-ID: <189206.rc969356433@nixpkgs.nixlore.dev>
In-Reply-To: <189206.patch.34456529c9dc@nixpkgs.nixlore.dev>
References: <189206@nixpkgs.nixlore.dev> <189206.patch.34456529c9dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189206#discussion_r969356433
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/scilab-bin/default.nix b/pkgs/applications/science/math/scilab-bin/default.nix
> @@ -1,100 +1,119 @@
> [...]
> +      xorg.libXext
> +      xorg.libXi
> +      xorg.libXrender
> +      xorg.libXtst
> +      xorg.libXxf86vm
> +    ];
> +
> +    fixupPhase = ''

This should be postFixup to not disable all other fixup hooks
