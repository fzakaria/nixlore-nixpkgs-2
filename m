From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] init labplot, cantor and supporting libraries
Date: Thu, 05 Jan 2023 22:07:48 +0000
Message-ID: <179752.rc1062937304@nixpkgs.nixlore.dev>
In-Reply-To: <179752.rc911446044@nixpkgs.nixlore.dev>
References: <179752@nixpkgs.nixlore.dev> <179752.rc911446044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179752#discussion_r1062937304
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/cantor.nix b/pkgs/applications/kde/cantor.nix
> @@ -0,0 +1,91 @@
> [...]
> +  # optional
> +  # analitza,
> +  # julia_17-bin,
> +  # libqalculate,
> +  # luajit,
> +  # python3,
> +  # R,
> +  # sage,

Do we link against them or just need to add them to PATH?
