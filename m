From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fcitx: remove version 4
Date: Sun, 12 Mar 2023 23:58:13 +0000
Message-ID: <220776.rc1133346064@nixpkgs.nixlore.dev>
In-Reply-To: <220776.patch.4e8ad00ae81e@nixpkgs.nixlore.dev>
References: <220776@nixpkgs.nixlore.dev> <220776.patch.4e8ad00ae81e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220776#discussion_r1133346064
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -502,6 +502,10 @@ mapAliases ({
>    fuse2fs = if stdenv.isLinux then e2fsprogs.fuse2fs else null; # Added 2022-03-27 preserve, reason: convenience, arch has a package named fuse2fs too.
>    fwupdate = throw "fwupdate was merged into fwupd"; # Added 2020-05-19
>  
> +  fcitx = throw "fcitx4 is deprecated, please use fcitx5 instead.";
> +  fcitx-engines = throw "fcitx4 is deprecated, please use fcitx5 instead.";
> +  fcitx-configtools = throw "fcitx4 is deprecated, please use fcitx5 instead.";

Missing dates
