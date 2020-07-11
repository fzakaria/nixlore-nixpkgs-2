From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: add options for hardware watchdog management
Date: Sat, 11 Jul 2020 12:03:24 +0000
Message-ID: <92759.c657053695@nixpkgs.nixlore.dev>
In-Reply-To: <92759@nixpkgs.nixlore.dev>
References: <92759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92759#issuecomment-657053695
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usage question:

On my thinkpad, I already see two different watchdogs:

```
❯ ls -la /dev|grep watchdog
crw-------   1 root root     10, 130 Jul  9 12:21 watchdog
crw-------   1 root root    245,   0 Jul  9 12:21 watchdog0
```

```
[   11.679080] iTCO_wdt: Intel TCO WatchDog Timer Driver v1.11
[   11.679213] iTCO_wdt: Found a Intel PCH TCO device (Version=4, TCOBASE=0x0400)
[   11.679329] iTCO_wdt: initialized. heartbeat=30 sec (nowayout=0)
```

How am I supposed to know which one is correct?
