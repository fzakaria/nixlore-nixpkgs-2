From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashrom: Install udev-rules file
Date: Tue, 29 Jun 2021 12:26:40 +0000
Message-ID: <128205.c870556064@nixpkgs.nixlore.dev>
In-Reply-To: <128205@nixpkgs.nixlore.dev>
References: <128205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128205#issuecomment-870556064
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure that is a Debianism. And not a well matching one at that.

> plugdev: Allows members to mount (only with the options nodev and nosuid, for security reasons) and umount removable devices through pmount. 

https://wiki.debian.org/SystemGroups

And yes, I think making access more granular is a security benefit, but you could also call me a hardening fanboy.
