From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-zfs: init at 2.0
Date: Fri, 15 Jul 2022 15:50:35 +0000
Message-ID: <181596.rc922296749@nixpkgs.nixlore.dev>
In-Reply-To: <181596.r1040473132@nixpkgs.nixlore.dev>
References: <181596@nixpkgs.nixlore.dev> <181596.r1040473132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181596#discussion_r922296749
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/plugins/zfs.nix b/pkgs/servers/monitoring/plugins/zfs.nix
> @@ -0,0 +1,40 @@
> [...]
> +, zfs
> +, sudo
> +}:
> +
> +let
> +  n="check_zfs";
> +in stdenv.mkDerivation {
> +  pname = "check-zfs";

Just a suggestion: I think it's better to leave it as `check_zfs` and not rename it.
