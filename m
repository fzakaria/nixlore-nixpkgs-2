From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] systemd v250
Date: Fri, 31 Dec 2021 11:02:09 +0000
Message-ID: <150491.c1003345310@nixpkgs.nixlore.dev>
In-Reply-To: <150491@nixpkgs.nixlore.dev>
References: <150491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150491#issuecomment-1003345310
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tested. Works for me on my laptop.

You aren't running with systemd-boot, are you? For me this branch killed systemd-boot (it doesn't load anymore).

**NOTE**: nvm somehow my secureboot signing key didn't sign the new bootloader. A bug but somewhere else in the stack :)
**NOTE2**: It also boots up on my GNOME notebok without any issues so far. I'll continue using this but perhaps this has been the least involved systemd bump in a while! 🥳
