From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE Plasma: Keyboard does not work with Wayland
Date: Wed, 29 Mar 2023 15:35:55 +0000
Message-ID: <223074.c1488856630@nixpkgs.nixlore.dev>
In-Reply-To: <223074@nixpkgs.nixlore.dev>
References: <223074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223074#issuecomment-1488856630
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK, and this is specifically on Wayland, correct? Does X11 work?

Yes, only Wayland is broken. X11 works.
I also flipped `xserver.libinput.enable = true;` (configuration.nix(5) does not tell what this does) to `false`, rebuilt without upgrading and rebooted, but with no avail -- same results.

>  Are events displayed in the Wayland session if you run `libinput debug-events`?

I have yet to establish other means of keyboard input to be able to type/run anything under Wayland.
