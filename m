From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Wed, 12 Apr 2023 17:21:42 +0000
Message-ID: <169116.rc1164428813@nixpkgs.nixlore.dev>
In-Reply-To: <169116.rc1163767116@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.rc1163767116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1164428813
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -445,6 +493,31 @@ in {
>          "${pkgs.libfido2}/lib/libfido2.so.1"
>        ] ++ jobScripts;
>  
> +      users = {
> +        root = {};

Yea it'll get it from stage 2, and I'm comfortable leaving that as is. If that ever gets messed up, we're in for all sorts of hurt anyway.
