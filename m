From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apps launched by xdg-open can misbehave when called from FHS envs or wrapped programs
Date: Sat, 08 Jul 2023 18:15:09 +0000
Message-ID: <160923.c1627450451@nixpkgs.nixlore.dev>
In-Reply-To: <160923@nixpkgs.nixlore.dev>
References: <160923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-1627450451
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So it sounds like both the NixOS and home-manager sway modules might not be adding all the necessary environment variables to this list? Presumably the `XDG_DATA_DIRS` and `PATH` ones?

Yeah it's missing those necessary variables for xdg-open in portals (portals can otherwise probably work with the variables they have though, e.g. for screenshare or file chooser)

> Out of curiosity, is there any issue with just using `--all` instead of listing each variable? Would it be worth updating the NixOS module to use that instead?

I don't realistically think there are issues, but maybe some people would not prefer that. I've not tried to get that changed. I think that is effectively the same as what DEs like GNOME do though
