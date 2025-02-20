From: "dzmitry-lahoda" <dzmitry-lahoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [SOLVED] mirroredBoots with / on tmpfs build error: Failed to get blkid info (returned 512) for / on tmpfs at /nix/store/<hash>-install-grub.pl line 202
Date: Thu, 20 Feb 2025 23:43:32 +0000
Message-ID: <130125.c2672959559@nixpkgs.nixlore.dev>
In-Reply-To: <130125@nixpkgs.nixlore.dev>
References: <130125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130125#issuecomment-2672959559
X-GitHub-Login: dzmitry-lahoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see this code 

https://github.com/NixOS/nixpkgs/blob/f60a759ae7003b321e7ff0c835fc03fa685b91e1/nixos/modules/system/boot/loader/grub/grub.nix#L715

so if I specify `device` it will specify `devices` it will specify `mirroredBoots`, and indeed I got `Failed to get blkid info (returned 512)`?
