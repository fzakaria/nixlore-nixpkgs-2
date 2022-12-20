From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Session Crashes with Auto-Login
Date: Tue, 20 Dec 2022 16:37:15 +0000
Message-ID: <103746.c1359694698@nixpkgs.nixlore.dev>
In-Reply-To: <103746@nixpkgs.nixlore.dev>
References: <103746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103746#issuecomment-1359694698
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also running into this problem with NixOS 22.11, encrypted ZFS, gdm on X and autoLogin: Gnome becomes visible for a second, then the screen turns black, and that's it. Actually I can't even switch to a terminal with ctrl+alt+f1,f2,... anymore either, only rebooting and booting from an earlier generation allowed me to disable autoLogin again. Haven't tried any of the workarounds, I think I'll just leave autoLogin disabled for now.
