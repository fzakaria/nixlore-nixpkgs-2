From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipfs: do not leak config to journal on startup
Date: Fri, 17 Jun 2022 21:24:11 +0000
Message-ID: <177561.rc900509196@nixpkgs.nixlore.dev>
In-Reply-To: <177561.patch.2a8bf9777d79@nixpkgs.nixlore.dev>
References: <177561@nixpkgs.nixlore.dev> <177561.patch.2a8bf9777d79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177561#discussion_r900509196
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
> @@ -257,7 +257,7 @@ in
>        '' + optionalString cfg.autoMigrate ''
>          ${pkgs.ipfs-migrator}/bin/fs-repo-migrations -to '${cfg.package.repoVersion}' -y

Can you put the nice description you gave this PR into the actual commit message so that it isn't lost?
