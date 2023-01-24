From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot: installation hard-fails when no bootloader was previously installed
Date: Tue, 24 Jan 2023 03:33:54 +0000
Message-ID: <201677.c1401352787@nixpkgs.nixlore.dev>
In-Reply-To: <201677@nixpkgs.nixlore.dev>
References: <201677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201677#issuecomment-1401352787
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fact that it works for you leads me to believe it's then 100% a me problem. I had an old creakily-built QEMU thing working a while back but I had to go with grub because I could never get UEFI working.

I'll work on a repro or try to figure what I'm omitting from my config. @winterqt are there places where you have to deviate heavily from https://nixos.org/manual/nixos/stable/index.html#sec-installation to get UTM working with systemd-boot, or does it pretty much work as is?
