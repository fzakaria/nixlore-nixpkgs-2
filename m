From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Tue, 11 Apr 2023 21:27:03 +0000
Message-ID: <169116.rc1163351143@nixpkgs.nixlore.dev>
In-Reply-To: <169116.rc1163339667@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.rc1163339667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1163351143
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/initrd-openvpn.nix b/nixos/modules/system/boot/initrd-openvpn.nix
> @@ -71,6 +78,14 @@ in
>      boot.initrd.network.postCommands = ''

The `network.postCommands` part is for scripted stage 1. The systemd stage 1 has been deliberately designed not to implement the `boot.initrd.*Commands` options, for reasons outlined in the original PR.
