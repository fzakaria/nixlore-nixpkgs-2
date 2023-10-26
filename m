From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkd just stops managing my wlan0 after some generation changes
Date: Thu, 26 Oct 2023 16:52:43 +0000
Message-ID: <195777.c1781492032@nixpkgs.nixlore.dev>
In-Reply-To: <195777@nixpkgs.nixlore.dev>
References: <195777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195777#issuecomment-1781492032
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately:

* This still seems to be needed. I was connected to a network with iwd, but networkd was not doing IP management on the interface.

Worse:

* now when I restart `systemd-udev-trigger` sway explodes

It would be great if we could root-cause/fix this, but I don't have the bandwidth to dig in.
