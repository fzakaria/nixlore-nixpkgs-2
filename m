From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add Waydroid
Date: Sun, 03 Oct 2021 21:19:25 +0000
Message-ID: <140200.c933027376@nixpkgs.nixlore.dev>
In-Reply-To: <140200@nixpkgs.nixlore.dev>
References: <140200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140200#issuecomment-933027376
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this but got stuck at `sudo waydroid init`, because I'm missing a kernel module.

```
(3232854) [23:15:00] % modprobe binder_linux
(3232854) [23:15:00] run: ['modprobe', 'binder_linux']
modprobe: FATAL: Module binder_linux not found in directory /run/current-system/kernel-modules/lib/modules/5.14.7
(3232854) [23:15:00] Failed to load binder driver
(3232854) [23:15:00] modprobe: FATAL: Module binder_linux not found in directory /run/current-system/kernel-modules/lib/modules/5.14.7
(3232854) [23:15:00] ERROR: Binder node "binder" for waydroid not found
```

Do you have a config to enable that module by chance @CajuM?
