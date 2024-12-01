From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootTools: add fw_printenv/fw_setenv tool
Date: Sun, 01 Dec 2024 14:34:21 +0000
Message-ID: <256625.rc1864913765@nixpkgs.nixlore.dev>
In-Reply-To: <256625.rc1864817078@nixpkgs.nixlore.dev>
References: <256625@nixpkgs.nixlore.dev> <256625.rc1864817078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256625#discussion_r1864913765
X-GitHub-Login: jmbaur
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

The comment in the postInstall step explains why. The programs are the same, just a different argv[0].
