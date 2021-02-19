From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS display freezes on tty7 after boot on Dell Vostro 5402
Date: Fri, 19 Feb 2021 03:46:38 +0000
Message-ID: <113196.c781795733@nixpkgs.nixlore.dev>
In-Reply-To: <113196@nixpkgs.nixlore.dev>
References: <113196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113196#issuecomment-781795733
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing this...

When using the latest NixOS GUI installation ISO (gnome and plasma5) https://nixos.org/download.html

The bootup sequence is fine. But then as it tries to enter the gnome desktop manager, the TTY7 ends up freezing with just a underscore that is either frozen or blinking. Switching to other TTYs works sometimes, it automatically switches back to TTY7 and still is frozen.

Ubuntu installation ISO did work, so this must be a configuration/driver issue for the X server.
