From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-zfs: init at 2.0
Date: Fri, 15 Jul 2022 15:40:00 +0000
Message-ID: <181596.rc922285986@nixpkgs.nixlore.dev>
In-Reply-To: <181596.r1040473132@nixpkgs.nixlore.dev>
References: <181596@nixpkgs.nixlore.dev> <181596.r1040473132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181596#discussion_r922285986
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/plugins/zfs.nix b/pkgs/servers/monitoring/plugins/zfs.nix
> @@ -0,0 +1,40 @@
> [...]
> +, fetchFromGitHub
> +, python3
> +, zfs
> +, sudo
> +}:
> +
> +let
> +  n="check_zfs";

Please reduce the scope of this variable to just `installPhase`.
