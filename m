From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] init labplot, cantor and supporting libraries
Date: Thu, 04 May 2023 21:23:38 +0000
Message-ID: <179752.rc1185532731@nixpkgs.nixlore.dev>
In-Reply-To: <179752.patch.abf66be4b208@nixpkgs.nixlore.dev>
References: <179752@nixpkgs.nixlore.dev> <179752.patch.abf66be4b208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179752#discussion_r1185532731
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/cantor.nix b/pkgs/applications/kde/cantor.nix
> @@ -0,0 +1,104 @@
> [...]
> +  # backends
> +  ++ lib.optional (analitza != null) analitza
> +  ++ lib.optional (julia != null) julia
> +  ++ lib.optional (libqalculate != null) libqalculate
> +  ++ lib.optional (luajit != null) luajit
> +  ++ lib.optional (python3 != null) python3
> +  ++ lib.optional (R != null) R
> +  ++ lib.optional (sage-with-env != null) sage-with-env

Overwriting packages with null is rather ugly, booleans should be used instead
