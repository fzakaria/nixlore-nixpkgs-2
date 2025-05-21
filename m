From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: COSMIC Desktop Environment
Date: Wed, 21 May 2025 14:25:19 +0000
Message-ID: <259641.c2898167125@nixpkgs.nixlore.dev>
In-Reply-To: <259641@nixpkgs.nixlore.dev>
References: <259641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259641#issuecomment-2898167125
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hmm pinentry e.g. gpg does not work (and fallback to ncurses), after run following command it works:
> > ```
> > dbus-update-activation-environment --systemd WAYLAND_DISPLAY
> > ```
> >
> > i believe we should that some code during `services.desktopManager.cosmic.enable`. Does somebody know a way?
> 
> I've had this issue way back with other Desktops, it might be a bigger issue or a some process Desktops need to check within a more universal nixos option?

This leads me to believe that the problem is with GPG itself, not COSMIC or any other desktop environments.
