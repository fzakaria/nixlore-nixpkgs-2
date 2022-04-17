From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: Installer tests for systemd stage 1
Date: Sun, 17 Apr 2022 21:58:33 +0000
Message-ID: <169113.rc851808519@nixpkgs.nixlore.dev>
In-Reply-To: <169113.patch.9ee5d61a16c1@nixpkgs.nixlore.dev>
References: <169113@nixpkgs.nixlore.dev> <169113.patch.9ee5d61a16c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169113#discussion_r851808519
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/installation-device.nix b/nixos/modules/profiles/installation-device.nix
> @@ -99,6 +99,10 @@ with lib;
>          stdenvNoCC # for runCommand
>          busybox
>          jq # for closureInfo
> +        # For initrd.systemd

Can't assume everybody knows about it yet.
```suggestion
        # For boot.initrd.systemd
```
