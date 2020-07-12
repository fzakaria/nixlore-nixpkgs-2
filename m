From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openrazer daemon stopped working
Date: Sun, 12 Jul 2020 17:31:39 +0000
Message-ID: <92959.c657252738@nixpkgs.nixlore.dev>
In-Reply-To: <92959@nixpkgs.nixlore.dev>
References: <92959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92959#issuecomment-657252738
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenRazer is a user service IIRC.

Can you see if `systemctl status --user openrazer` works on your end?

Output from command
```

● openrazer-daemon.service - Daemon to manage razer devices in userspace
     Loaded: loaded (/nix/store/l9i06ahwxpmq2gvfg9chxvkp5zqxzxpr-unit-openrazer-daemon.service/openrazer-daemon.service; enabled; vendor preset: enabled)
     Active: active (running) since Wed 2020-07-01 15:58:43 EDT; 1 weeks 3 days ago
       Docs: man:openrazer-daemon(8)
   Main PID: 2932 (openrazer-daemo)
     CGroup: /user.slice/user-1000.slice/user@1000.service/openrazer-daemon.service
             └─2932 openrazer-daemon

Jul 01 15:58:43 nixtoo openrazer-daemon[2932]: Starting daemon.
Jul 01 15:58:43 nixtoo systemd[2592]: Started Daemon to manage razer devices in userspace.
Jul 01 15:58:43 nixtoo openrazer-daemon[2932]: 2020-07-01 15:58:43 | razer                          | INFO     | Initialising Daemon (v2.7.0). Pid: 2932
Jul 01 15:58:43 nixtoo openrazer-daemon[2932]: 2020-07-01 15:58:43 | razer.screensaver              | INFO     | Initialising DBus Screensaver Monitor
Jul 01 15:58:43 nixtoo openrazer-daemon[2932]: 2020-07-01 15:58:43 | razer                          | INFO     | Found device.0: 0003:1532:0226.0004
Jul 01 15:58:43 nixtoo openrazer-daemon[2932]: 2020-07-01 15:58:43 | razer.device0                  | INFO     | Initialising device.0 RazerHuntsmanElite
Jul 01 15:58:43 nixtoo openrazer-daemon[2932]: 2020-07-01 15:58:43 | razer.device0                  | INFO     | Putting device into driver mode. Daemon will han>
Jul 01 15:58:43 nixtoo openrazer-daemon[2932]: 2020-07-01 15:58:43 | razer                          | INFO     | Found device.1: 0003:1532:0046.0005
Jul 01 15:58:43 nixtoo openrazer-daemon[2932]: 2020-07-01 15:58:43 | razer.device1                  | INFO     | Initialising device.1 RazerMambaTE
Jul 01 15:58:44 nixtoo openrazer-daemon[2932]: 2020-07-01 15:58:44 | razer                          | INFO     | Serving DBus
```
