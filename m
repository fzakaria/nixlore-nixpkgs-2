From: "robbins" <robbins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkd just stops managing my wlan0 after some generation changes
Date: Fri, 26 Jan 2024 19:39:12 +0000
Message-ID: <195777.c1912594058@nixpkgs.nixlore.dev>
In-Reply-To: <195777@nixpkgs.nixlore.dev>
References: <195777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195777#issuecomment-1912594058
X-GitHub-Login: robbins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also happening here with iwd and systemd-networkd. Frustrating when SSH'd in and you get disconnected.

Typically only a reboot fixes it for me. Trying the systemd restart udev-settle workaround causes my laptop (on Hyprland) to completely freeze up to the point I can't even switch to another TTY.

On desktop, I am still able to switch TTYs, but my wlan0 interface no longer shows up.
