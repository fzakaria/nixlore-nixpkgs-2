From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootTools: add fw_printenv/fw_setenv tool
Date: Sun, 01 Dec 2024 14:53:37 +0000
Message-ID: <256625.rc1864919612@nixpkgs.nixlore.dev>
In-Reply-To: <256625.rc1864817078@nixpkgs.nixlore.dev>
References: <256625@nixpkgs.nixlore.dev> <256625.rc1864817078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256625#discussion_r1864919612
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -147,19 +147,26 @@ in {
> [...]
> +
>      filesToInstall = [
>        "tools/dumpimage"
>        "tools/fdtgrep"
>        "tools/kwboot"
>        "tools/mkenvimage"
>        "tools/mkimage"
> +      "tools/env/fw_printenv"

I see that, but I thought filesToInstall applies after the package is built. Meaning the symlink is not copied.
