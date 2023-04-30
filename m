From: "antoniocorbi" <antoniocorbi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dwl
Date: Sun, 30 Apr 2023 08:58:26 +0000
Message-ID: <228706.c1528974632@nixpkgs.nixlore.dev>
In-Reply-To: <228706@nixpkgs.nixlore.dev>
References: <228706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228706#issuecomment-1528974632
X-GitHub-Login: antoniocorbi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @kirillrdy !
Thanks for your  response :)

I'v been using a patched dwl in Arch linux and I wanted to reproduce my working environment under Nixos. I know my hardware works because it does so under Arch without problems.

I'm not new to gnu/linux (Debian, Arch) but Nixos is another kind of beast, so I think the problem is on my side trying to grok Nixos.

At this moment documentation is a bit confusing for me (old way commands like nix-*, new style commands like 'new subcommand ...', flakes, etc...). It is all a bit messy...the manual still recommends nix-env...but I see more advanced users/projects using flakes that, btw, are marked as experimental. 

I do hope 23.05 gets a section in the manual in this respect with the _blessed_ way of using nixos, it would be of much help for people starting with it like me :)

So finally I decided to try vanilla 0.4 dwl pkg with no luck. 

When I log into VT1 console and start dwl as I do under Arch I get  a black screen, then I tried vanilla sway pkg with the same black screen, so for Hyprland...it seems the only DE I got working was gnome wayland.

The only log I got about this problem (black screen) was a 'xdg-desktop-portal.service time out' with dwl/sway/Hyprland.

Any help is much appreciated as I would like to try Nixos more in depth.

Thanks!
