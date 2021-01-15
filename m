From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_how_to_install_Maplesoft_Maple_2019.0_on_Linux_by_any_way?= =?utf-8?q?=EF=BC=9F?=
Date: Fri, 15 Jan 2021 17:53:01 +0000
Message-ID: <97498.c761088719@nixpkgs.nixlore.dev>
In-Reply-To: <97498@nixpkgs.nixlore.dev>
References: <97498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97498#issuecomment-761088719
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> May I ask how to install Maple on nixos here?
> 
> I've gotten the installer, make it executable, and just got this message even if I use `sh -x `:
> 
> ```shell
> ./Maple2019.2LinuxX64Installer.run: cannot execute binary file`
> ```
> 
> What should I do to open the installer?

Your best bet is to run a supported Linux Distro (in a Virtual Machine). 
Your other option is fiddling around with patchelf and/or using an FHS environment.
