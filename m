From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Laptop Reboots on high disk usage.
Date: Tue, 16 Mar 2021 12:25:47 +0000
Message-ID: <116484.c800215743@nixpkgs.nixlore.dev>
In-Reply-To: <116484@nixpkgs.nixlore.dev>
References: <116484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116484#issuecomment-800215743
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have everything backed up and am waiting on a new computer to arrive so I'm not too worried about the disk going bad. It is definitely good to keep that as  the first response though.

I appear to have hardware watchdogs `/dev/watchdog` and `/dev/watchdog1` (not 100% about the name of the second one) but systemd isn't configured to use them so I wouldn't expect that they are causing the reboots.

In my case it seems like generally the disk does eventually accept the writes, so in this case I think it would be best if it didn't reboot. I'm pretty sure the screen lockups are just caused by GNOME Shell blocking on the disk for some reason. I've had cases where I was playing a video and the audio continued for a very significant length of time even though the display was frozen.
