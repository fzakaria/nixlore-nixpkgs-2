From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _1password-gui: 8.10.4 -> 8.10.6
Date: Fri, 19 May 2023 03:16:26 +0000
Message-ID: <232718.c1553942122@nixpkgs.nixlore.dev>
In-Reply-To: <232718@nixpkgs.nixlore.dev>
References: <232718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232718#issuecomment-1553942122
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does anyone else (not new) encourage an issue with Sway/Wayland and https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/1password-gui/linux.nix#LL135C22-L135C22 that copying e.g. to Sublime/IntelliJ IDE/Alacrity regardless of the field and direct or via dot-menu/actions it will not work. The support wasn't sure about it either.

If so can we remove it because I need the option for other tools to be enabled but it breaks for me the UX in 1Password.

As soon as I remove the referenced line and rebuild/restart 1Password it works fine. (retested just now)
