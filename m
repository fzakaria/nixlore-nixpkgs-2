From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: electrum wayland foreign distro broken
Date: Sat, 11 Mar 2023 09:19:11 +0000
Message-ID: <220260.c1464868892@nixpkgs.nixlore.dev>
In-Reply-To: <220260@nixpkgs.nixlore.dev>
References: <220260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220260#issuecomment-1464868892
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> perhaps it is looking to start on opengl ?
> 
> ` ` ` ➜ infra-guix git:(main) neofetch .. `. florian@gram2022 `` --..```.. `` `` ..```..-- `` ---------------- .-:///-:::. `` -:::///:-. OS: Guix System x86_64 ````.::: `` `` :::.```` Host: 17Z90Q-K.AAC7U1 0.1 -//: `` -::- Kernel: 6.1.15 ://: -::- Uptime: 13 hours, 15 mins `///- .:::` Packages: 206 (guix-system), 8 (guix-user), 222 (nix-user), 8 (flatpak) -+++-:::. Shell: zsh 5.8.1 :+/:::- Resolution: 2560x1600 `-....` DE: GNOME 42.4 WM: Mutter Terminal: .kgx-real CPU: 12th Gen Intel i7-1260P (16) @ 4.700GHz GPU: Intel Device 46a6 Memory: 3290MiB / 15726MiB
> 
> ` ` `

so i dont have any sold leads to try to investigate this, but maybe this helps

1) try to install same package via nix on a common linux distro in a vm, eg ubuntu, if it works, we can look further and similarities /differences
2) i assume dbus is pretty vital, try symlinking maybe its expecting dbus in different location to what guix does

otherwise, maybe someone else who knows whats going on will find this issue :-) all the best
