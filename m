From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Wed, 13 Apr 2022 02:43:46 +0000
Message-ID: <161788.c1097493471@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1097493471
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, I do not think using `setxkbcommon` behind GNOME Settings Daemon’s back will do us any good. Looking at GNOME Control Center source, it does indeed [use `org.gnome.desktop.input-sources` GSettings schema](https://gitlab.gnome.org/GNOME/gnome-control-center/-/blob/88277534a5f5326685f63e89e88c2ccc99413ec1/panels/keyboard/cc-input-list-box.c#L440), so I guess that is the correct way.

I just tested Cinnamon while being in Spanish and used special characters in my name and password. Since the installed keyboard was the same that I used while setting up (done automatically by calamares), it all worked pretty seamlessly. I'll test gnome next to see what the issue with GDM was, diving into gsettings is not something I look forward too
