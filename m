From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.xserver.libinput configuration never written in /etc/X11/xorg.conf.d/40-libinput.conf
Date: Thu, 25 May 2023 12:30:17 +0000
Message-ID: <230581.c1562823811@nixpkgs.nixlore.dev>
In-Reply-To: <230581@nixpkgs.nixlore.dev>
References: <230581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230581#issuecomment-1562823811
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I'm experiencing the same issue so my touchpad is almost unusable at the moment.~~

~~I couldn't find anything suspicious changes in these files recently:~~
- ~~https://github.com/NixOS/nixpkgs/commits/master/nixos/modules/services/x11/hardware/libinput.nix~~
- ~~https://github.com/NixOS/nixpkgs/commits/nixos-unstable/nixos/modules/services/x11/xserver.nix~~

~~Libinput was updated from 1.22.1 to 1.23.0 in April. Could that affect? https://github.com/NixOS/nixpkgs/pull/223886~~

~~Or any other ideas why this has broken?~~
