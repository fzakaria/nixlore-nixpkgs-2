From: "alsvartr" <alsvartr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia: driver/library version mismatch
Date: Thu, 23 Sep 2021 09:33:58 +0000
Message-ID: <138943.c925650227@nixpkgs.nixlore.dev>
In-Reply-To: <138943@nixpkgs.nixlore.dev>
References: <138943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138943#issuecomment-925650227
X-GitHub-Login: alsvartr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In my experience this means "time to reboot". This happens when your running kernel is using a different nvidia driver than the driver you have most recently done a nixos-rebuild with.

No, it's not. 

```
>:/ uptime 
 12:32:57  up   0:00,  1 user,  load average: 0,82, 0,19, 0,06
>:/ nvidia-smi 
Failed to initialize NVML: Driver/library version mismatch
```
