From: "roosemberth" <roosemberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.network.ssh.hostKeys expects hostkey on target machine
Date: Sat, 03 Oct 2020 22:19:21 +0000
Message-ID: <98100.c703171492@nixpkgs.nixlore.dev>
In-Reply-To: <98100@nixpkgs.nixlore.dev>
References: <98100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98100#issuecomment-703171492
X-GitHub-Login: roosemberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hitting this bug. This is problematic for me since I bootstrap machines using `sudo nixos-install --root /mnt/ --system $(readlink -f result)` into USB keys without booting the system.
