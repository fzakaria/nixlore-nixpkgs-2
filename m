From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Tue, 11 Apr 2023 21:12:13 +0000
Message-ID: <169116.rc1163339667@nixpkgs.nixlore.dev>
In-Reply-To: <169116.patch.834ec135ce71@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.patch.834ec135ce71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1163339667
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/initrd-openvpn.nix b/nixos/modules/system/boot/initrd-openvpn.nix
> @@ -71,6 +78,14 @@ in
>      boot.initrd.network.postCommands = ''

Why do we have OpenVPN both as postCommand forking off and as a systemd unit?
