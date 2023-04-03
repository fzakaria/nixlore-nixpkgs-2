From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecation of `dhclient` breaks cloud-init's network-config.
Date: Mon, 03 Apr 2023 10:49:41 +0000
Message-ID: <215571.c1494096892@nixpkgs.nixlore.dev>
In-Reply-To: <215571@nixpkgs.nixlore.dev>
References: <215571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215571#issuecomment-1494096892
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am currently working on a patch that allows cloud-init to utilize udhcpc instead of dhclient. Udhcpc, which is coming from busybox and is already employed by [initrd-network](https://github.com/NixOS/nixpkgs/blob/5a14c3026691eec4b0e6618a48d7957c2e6d4c3f/nixos/modules/system/boot/initrd-network.nix#L132), offers a potential alternative solution. However, I am not sure this kind of patch would be accepted upstream.

If by upstream, you meant NixOS, I am all for it as this is a nasty problem.
If by upstream, you meant cloud-init, I have no opinion :D.
