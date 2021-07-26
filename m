From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Mon, 26 Jul 2021 12:22:02 +0000
Message-ID: <130380.c886654185@nixpkgs.nixlore.dev>
In-Reply-To: <130380@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#issuecomment-886654185
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>There are no logs when i try to lock. Maybe with enabled debugging?

Just updated the issue description to add pantheon.debug options.

> One security issue i found is that locking does not work. Try to suspend and resume, you are directly on the desktop without typing in your password. It is enabled in the settings.

Suspend and resume works for me and the screen does lock on my system. Will be great if you can check `/var/log/lightdm/lightdm.log` or other logs (you may use `gnome-logs`) and maybe try other desktop environment and see if the problem is still there (I guess debugging have to be enabled...)

To start with, is this a problem that already happens before the Pantheon 6 upgrade? can you see messages like this when trying to suspend your system? For locking, can the issue reproduce on a VM system?

![2021-07-26 20-30-37 的屏幕截图](https://user-images.githubusercontent.com/20080233/126989048-e7d2c134-61a9-4193-94a7-f98a98324389.png)
