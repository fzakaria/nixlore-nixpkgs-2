From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pacman miss dependencies fakeroot
Date: Fri, 28 Jul 2023 10:46:43 +0000
Message-ID: <245839.c1655477085@nixpkgs.nixlore.dev>
In-Reply-To: <245839@nixpkgs.nixlore.dev>
References: <245839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245839#issuecomment-1655477085
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're using an Arch-like distro, you can simply install `base-devel` on your system. If not, then building an Arch package directly on your host system through `makepkg` is not supported, since it requires Arch packages to be installed on your system. BTW, it's always recommended to [build in a clean chroot](https://wiki.archlinux.org/title/DeveloperWiki:Building_in_a_clean_chroot). I've packaged devtools in [Archix](https://github.com/SamLukeYes/archix/).
