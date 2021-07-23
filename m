From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No disk space in 21.05 VirtualBox OVA
Date: Fri, 23 Jul 2021 20:50:09 +0000
Message-ID: <131128.c885906815@nixpkgs.nixlore.dev>
In-Reply-To: <131128@nixpkgs.nixlore.dev>
References: <131128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131128#issuecomment-885906815
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lassulus 

 - https://github.com/NixOS/nixpkgs/blob/04697264a425c1ea27b463fd660c95259b76f4a6/nixos/modules/virtualisation/virtualbox-image.nix#L13-L20

I think that's setting the disk image size.

Which is given here:

 - https://github.com/NixOS/nixpkgs/blob/04697264a425c1ea27b463fd660c95259b76f4a6/nixos/modules/virtualisation/virtualbox-image.nix#L131

I haven't had time to take a look, I wonder what `lsblk` looks like; is it a situation where `growPartition` fails?

 - https://github.com/NixOS/nixpkgs/blob/04697264a425c1ea27b463fd660c95259b76f4a6/nixos/modules/virtualisation/virtualbox-image.nix#L196
