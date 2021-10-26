From: "rambip" <rambip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 41 starts in X11 by default
Date: Tue, 26 Oct 2021 16:23:19 +0000
Message-ID: <142882.c952104927@nixpkgs.nixlore.dev>
In-Reply-To: <142882@nixpkgs.nixlore.dev>
References: <142882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142882#issuecomment-952104927
X-GitHub-Login: rambip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand: 
- with lightdm, gnome start on Xorg and I can't make it work on wayland
- with gdm, everything works well (wayland, Xwayland ...) but I have no idea what he is doing.
- manually, I can start gnome-shell or gnome-session on wayland but Xwayland will not work (gimp doesn't create a window for exemple)

What is the right way to start gnome (with Xwayland) without using a display manager ?
(I would like to chose between gnome and sway at boot, and I tried to do it in a DM)
