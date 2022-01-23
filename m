From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: feature request: use Fedora's pre-signed UEFI shim to support Secure Boot systems
Date: Sun, 23 Jan 2022 06:24:12 +0000
Message-ID: <156270.c1019424183@nixpkgs.nixlore.dev>
In-Reply-To: <156270@nixpkgs.nixlore.dev>
References: <156270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156270#issuecomment-1019424183
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also along these lines, it would be nice to have a way to say "grub, don't touch EFI vars, but shim is allowed to use efibootmgr", so that the user could ensure that only the shim is poked into their EFI system boot manager. From what I see, it looks like the "canTouchEFIVars" or whatever is set a level up from the individual bootloader settings.
