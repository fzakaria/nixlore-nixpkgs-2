From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadd-notification-center: 1.7.3 -> 2021-03-10 and service files for dbus and systemd
Date: Sat, 13 Mar 2021 18:42:54 +0000
Message-ID: <113222.c798765246@nixpkgs.nixlore.dev>
In-Reply-To: <113222@nixpkgs.nixlore.dev>
References: <113222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113222#issuecomment-798765246
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found this patch phuhl/linux_notification_center#121 that switches to env-locale. @teto Your problem was reported upstream in phuhl/linux_notification_center#63 and that patch should fix it. 

But it didn't apply cleanly to 1.7.3, so I just updated the package to the latest commit. It would be great if you could test it, since I wan't able to reproduce your issue.

And to fix my issue I added a patch from an open PR to simplify the dbus and systemd service files.
