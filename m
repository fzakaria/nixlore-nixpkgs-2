From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox: segmentation fault (core dumped)
Date: Sun, 02 Apr 2023 23:23:20 +0000
Message-ID: <221346.c1493465713@nixpkgs.nixlore.dev>
In-Reply-To: <221346@nixpkgs.nixlore.dev>
References: <221346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221346#issuecomment-1493465713
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding `ibt=off` to the kernel parameters as suggested here https://wiki.archlinux.org/title/VirtualBox#Freeze_during_virtual_machine_startup_with_11th_generation_Intel_CPU seems to work around it for me.

Interesting. This does not change anything for me. Can you start a VM with Audio Driver set to ALSA Audio ?

AFAIK the version 530 of Nvidia driver is supposed to solve the ibt  issue
