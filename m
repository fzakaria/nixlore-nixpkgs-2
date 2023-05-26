From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: introduce `virtualisation.directBoot`
Date: Fri, 26 May 2023 22:11:44 +0000
Message-ID: <234034.c1565014339@nixpkgs.nixlore.dev>
In-Reply-To: <234034@nixpkgs.nixlore.dev>
References: <234034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234034#issuecomment-1565014339
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> directBoot is a QEMU specific feature: https://qemu-project.gitlab.io/qemu/system/linuxboot.html

I wouldn't say that — lots of environments where there might be NixOS installations have support for direct booting Linux.  Other VMMs, iPXE, kexec-based bootloaders, …

But I agree that it wouldn't make sense for it to be a bootloader option, as, aside from test-specific stuff, "direct boot" is just the absence of a bootloader.
