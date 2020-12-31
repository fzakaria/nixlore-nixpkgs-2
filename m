From: "sdier" <sdier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 B+ can't boot with latest kernel 5.7.19
Date: Thu, 31 Dec 2020 02:55:27 +0000
Message-ID: <97064.c752824791@nixpkgs.nixlore.dev>
In-Reply-To: <97064@nixpkgs.nixlore.dev>
References: <97064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97064#issuecomment-752824791
X-GitHub-Login: sdier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to boot using 'setenv' for each of the values in the last update and then using:
sysboot mmc 0:2 any 0x02c00000 /boot/extlinux/extlinux.conf

This might help someone who just wants to boot up and go back to another kernel for now.
