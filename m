From: "rambip" <rambip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 41 starts in X11 by default
Date: Wed, 27 Oct 2021 08:10:17 +0000
Message-ID: <142882.c952649023@nixpkgs.nixlore.dev>
In-Reply-To: <142882@nixpkgs.nixlore.dev>
References: <142882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142882#issuecomment-952649023
X-GitHub-Login: rambip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do not think running GNOME Shell using anything else but GDM is supported. You could probably go the other way around and launch Sway using GDM.
> […](#)
> On Tue, Oct 26 2021 at 09:23:31 -0700, Antonin Peronnet ***@***.***> wrote: I don't understand: with lightdm, gnome start on Xorg and I can't make it work on wayland with gdm, everything works well (wayland, Xwayland ...) but I have no idea what he is doing. manually, I can start gnome-shell or gnome-session on wayland but Xwayland will not work (gimp doesn't create a window for exemple) What is the right way to start gnome (with Xwayland) without using a display manager ? (I would like to chose between gnome and sway at boot, and I tried to do it in a DM) — You are receiving this because you were mentioned. Reply to this email directly, view it on GitHub, or unsubscribe. Triage notifications on the go with GitHub Mobile for iOS or Android.

I would be interested in doing that to, but I don't know how to do it.
I have programs.sway enabled in my system config and a user config with home-manager.

It would be nice to know how Xwayland is started by gdm though ...
