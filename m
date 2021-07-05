From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Arcan environment
Date: Mon, 05 Jul 2021 17:52:37 +0000
Message-ID: <128970.rc664072047@nixpkgs.nixlore.dev>
In-Reply-To: <128970.patch.8c6d94298487@nixpkgs.nixlore.dev>
References: <128970@nixpkgs.nixlore.dev> <128970.patch.8c6d94298487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128970#discussion_r664072047
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/arcan/wrapper.nix b/pkgs/desktops/arcan/wrapper.nix
> @@ -0,0 +1,28 @@
> [...]
> +, appls ? [ ]
> +, name ? "arcan-wrapped"
> +}:
> +
> +symlinkJoin rec {
> +  inherit name;
> +
> +  paths = appls ++ [ arcan ];

appls?
