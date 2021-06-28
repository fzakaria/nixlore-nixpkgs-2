From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: add latestCompatibleLinuxPackages option
Date: Mon, 28 Jun 2021 18:40:00 +0000
Message-ID: <126980.rc660028888@nixpkgs.nixlore.dev>
In-Reply-To: <126980.patch.c276b34f4bff@nixpkgs.nixlore.dev>
References: <126980@nixpkgs.nixlore.dev> <126980.patch.c276b34f4bff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126980#discussion_r660028888
X-GitHub-Login: Atemu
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

Perhaps just declare the kernels explicitly here, shouldn't be much extra work (search & replace)
