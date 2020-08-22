From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.imwheel: sleep 3s before restarting
Date: Sat, 22 Aug 2020 14:32:55 +0000
Message-ID: <95986.c678648205@nixpkgs.nixlore.dev>
In-Reply-To: <95986@nixpkgs.nixlore.dev>
References: <95986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95986#issuecomment-678648205
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil no, only successes. This is the log from several reboots.

```
-- Reboot --
Aug 22 13:59:11 nixos-mainframe systemd[1976]: Started imwheel service.
Aug 22 13:59:11 nixos-mainframe imwheel[2051]: INFO: imwheel is not running as a daemon.
Aug 22 13:59:11 nixos-mainframe imwheel[2051]: INFO: imwheel started (pid=2051)
Aug 22 13:59:11 nixos-mainframe systemd[1976]: imwheel.service: Succeeded.
-- Reboot --
Aug 22 14:23:36 nixos-mainframe systemd[1984]: Started imwheel service.
Aug 22 14:23:36 nixos-mainframe imwheel[2061]: INFO: imwheel is not running as a daemon.
Aug 22 14:23:36 nixos-mainframe imwheel[2061]: INFO: imwheel started (pid=2061)
Aug 22 14:23:37 nixos-mainframe systemd[1984]: imwheel.service: Succeeded.
-- Reboot --
Aug 22 14:40:32 nixos-mainframe systemd[1977]: Started imwheel service.
Aug 22 14:40:32 nixos-mainframe imwheel[2045]: INFO: imwheel is not running as a daemon.
Aug 22 14:40:32 nixos-mainframe imwheel[2045]: INFO: imwheel started (pid=2045)
Aug 22 14:40:32 nixos-mainframe systemd[1977]: imwheel.service: Succeeded.
```
