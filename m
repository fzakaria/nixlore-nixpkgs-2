From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: add latestCompatibleLinuxPackages option
Date: Tue, 06 Jul 2021 01:37:43 +0000
Message-ID: <126980.rc664181205@nixpkgs.nixlore.dev>
In-Reply-To: <126980.rc660028888@nixpkgs.nixlore.dev>
References: <126980@nixpkgs.nixlore.dev> <126980.rc660028888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126980#discussion_r664181205
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -14,6 +14,9 @@
>  # Kernel dependencies
>  , kernel ? null
>  , enablePython ? true
> +
> +# for determining the latest compatible linuxPackages
> +, pkgs

applied
