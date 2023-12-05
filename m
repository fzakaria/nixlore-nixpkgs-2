From: "alex-robbins" <alex-robbins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-tweaks: "Suspend when lid closed" option leaks store path in home directory
Date: Tue, 05 Dec 2023 07:41:28 +0000
Message-ID: <140336.c1840168683@nixpkgs.nixlore.dev>
In-Reply-To: <140336@nixpkgs.nixlore.dev>
References: <140336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140336#issuecomment-1840168683
X-GitHub-Login: alex-robbins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It sounds like this feature (the "Suspend when lid closed" option) [was removed](https://gitlab.gnome.org/GNOME/gnome-tweaks/-/commit/782c881ee8c46a3170d192a47b9070514adbafb2) from gnome-tweaks as it was considered out-of-scope for that tool. It [has been suggested](https://gitlab.gnome.org/GNOME/gnome-control-center/-/issues/1223) that this feature ought to be implemented in Gnome Settings proper, instead of Tweaks, but that hasn't happened yet. 

So, it seems that as of Gnome 45 or so, neither Tweaks nor Settings has an option to prevent systemd from suspending on lid switch.

I am therefore closing this issue as it is no longer relevant or applicable to current versions of gnome-tweaks. Anyone who still has a `~/.config/autostart/ignore-lid-switch-tweak.desktop` should probably remove it.
