From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fcitx5: autostart with xserver
Date: Thu, 17 Jun 2021 10:45:53 +0000
Message-ID: <125303.c863134574@nixpkgs.nixlore.dev>
In-Reply-To: <125303@nixpkgs.nixlore.dev>
References: <125303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125303#issuecomment-863134574
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxalica 
I have a try for kime, but it is the same as fcitx5. There is not a dir named `/etc/xdg/autostart`, though they have that dir in stores. Furthermore, `xdg.autostart.enable` is `true` with `nixos-option` and there is only one daemon of fcitx5 started on my machine with systemd.

These files are under `/run/current-system/sw/etc/xdg/autostart`, but fcitx5 isn't autostart.

I tried `xdg-launch` with the desktop file under above dir and it worked. However, there is no daemon after login.

My nixos version: `21.05.596.3a2e0c36e79 (Okapi)`
