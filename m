From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/waydroid: Init module Waydroid
Date: Fri, 26 Nov 2021 03:30:26 +0000
Message-ID: <141076.c979661116@nixpkgs.nixlore.dev>
In-Reply-To: <141076@nixpkgs.nixlore.dev>
References: <141076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141076#issuecomment-979661116
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey there. I am also having trouble running this. I can seemingly reach the point where I run `waydroid session start` and then the log shows:
```
(852824) [04:22:42] Failed to add service waydroidhardware: -1
(875088) [04:22:43] Failed to add service waydroidusermonitor: -1
(875088) [04:22:43] Failed to add service waydroidclipboard: -1
```
Not really sure what’s going on there.

By the way, since `waydroid session start` is not supposed to be run as root I needed to give my user write permission for /var/lib/waydroid and /var/lib/waydroid/waydroid.log. Is that maybe something that could be made easier in the module?
