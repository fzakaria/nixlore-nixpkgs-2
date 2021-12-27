From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 41 starts in X11 by default
Date: Mon, 27 Dec 2021 10:47:14 +0000
Message-ID: <142882.c1001503506@nixpkgs.nixlore.dev>
In-Reply-To: <142882@nixpkgs.nixlore.dev>
References: <142882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142882#issuecomment-1001503506
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a few updates of the system and tweaks to the kernel, GNOME starts properly in Wayland. Not sure what the cause was in the first place, but it seems to be fixed now.

However, I've got a new small issue, being that whenever I log in, I have to wait for a few seconds before the Shell pops up. I've checked `journalctl` but not sure what I should be looking for. I'll open a separate issue if it's outside the scope of this one.
