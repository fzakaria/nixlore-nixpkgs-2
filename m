From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fwupd: 1.7.2 -> 1.7.6
Date: Sat, 26 Feb 2022 09:44:36 +0000
Message-ID: <161935.rc815292100@nixpkgs.nixlore.dev>
In-Reply-To: <161935.patch.3d59b0a50dcb@nixpkgs.nixlore.dev>
References: <161935@nixpkgs.nixlore.dev> <161935.patch.3d59b0a50dcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161935#discussion_r815292100
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/default.nix b/pkgs/os-specific/linux/firmware/fwupd/default.nix
> @@ -50,6 +50,9 @@
> [...]
>  , runCommand
>  , unstableGitUpdater
> +, modemmanager
> +, libqmi
> +, libmbim
>  }:
>  
>  let

Looks like `fwupd-efi` and `fwupd.test-firmware` are up to date.
