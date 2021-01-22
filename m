From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Clean up how linux and gcc config is specified
Date: Fri, 22 Jan 2021 03:24:20 +0000
Message-ID: <107214.rc562364146@nixpkgs.nixlore.dev>
In-Reply-To: <107214.patch.892998961458@nixpkgs.nixlore.dev>
References: <107214@nixpkgs.nixlore.dev> <107214.patch.892998961458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107214#discussion_r562364146
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
> @@ -252,35 +255,37 @@ rec {
> [...]
>      # Define `CONFIG_MACH_GURUPLUG' (see
> -    # <http://kerneltrap.org/mailarchive/git-commits-head/2010/5/19/33618>)
> +    # <http://  trap.org/mailarchive/git-commits-head/2010/5/19/33618>)
>      # and other GuruPlug-specific things.  Requires the `guruplug-defconfig'
>      # patch.
> -
> -    kernelBaseConfig = "guruplug_defconfig";
> +    linux-kernel. BaseConfig = "guruplug_defconfig";

BaseConfig should be baseConfig
