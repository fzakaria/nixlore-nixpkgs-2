From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/installer: test /boot on ZFS
Date: Mon, 27 Mar 2023 19:55:39 +0000
Message-ID: <223412.rc1149728978@nixpkgs.nixlore.dev>
In-Reply-To: <223412@nixpkgs.nixlore.dev>
References: <223412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223412#discussion_r1149728978
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -634,6 +634,7 @@ in
>        // {
>          "zfs/zed.d/zed.rc".text = zedConf;
>          "zfs/zpool.d".source = "${cfgZfs.package}/etc/zfs/zpool.d/";
> +        "zfs/compatibility.d".source =  "${cfgZfs.package}/share/zfs/compatibility.d/";

Could you do a separate commit to introduce this change and explain why is it needed?
