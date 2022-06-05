From: "HadetTheUndying" <HadetTheUndying@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak can't access system fonts and icons
Date: Sun, 05 Jun 2022 21:48:21 +0000
Message-ID: <119433.c1146889128@nixpkgs.nixlore.dev>
In-Reply-To: <119433@nixpkgs.nixlore.dev>
References: <119433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119433#issuecomment-1146889128
X-GitHub-Login: HadetTheUndying
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My solution: `fonts.fontDir.enable = true;` `ln -s /run/current-system/sw/share/X11/fonts ~/.local/share/fonts` `flatpak install flatseal` then enable the `All system files` option for your application in flatseal.

That's not really a great solution since it pretty much eliminates the security benefits of running proprietary apps inside flatpak containers
