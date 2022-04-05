From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-stage-1: Softcode bin tools...
Date: Tue, 05 Apr 2022 08:55:08 +0000
Message-ID: <167242.rc842539114@nixpkgs.nixlore.dev>
In-Reply-To: <167242.patch.acf089edefdf@nixpkgs.nixlore.dev>
References: <167242@nixpkgs.nixlore.dev> <167242.patch.acf089edefdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167242#discussion_r842539114
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -128,11 +128,7 @@ let
>      name = "initrd-emergency-env";

general bin or emergency bin?
