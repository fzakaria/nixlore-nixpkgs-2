From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vorta: 0.7.1 -> 0.7.2
Date: Sun, 31 Jan 2021 17:48:51 +0000
Message-ID: <111413.r579917791@nixpkgs.nixlore.dev>
In-Reply-To: <111413@nixpkgs.nixlore.dev>
References: <111413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111413#pullrequestreview-579917791
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/111413#issuecomment-770419796)
- [ ] all depending packages build
- [x] executables tested on x86_64

```bash
...ew/pr-111413]$ ./results/vorta/bin/vorta --version
Vorta 0.7.2

...ew/pr-111413]$ ./results/vorta/bin/vorta 
Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
2021-01-31 18:39:49,882 - vorta.i18n - DEBUG - Loading translation succeeded for ['en', 'en-US', 'en-Latn-US'].
2021-01-31 18:39:49,898 - apscheduler.scheduler - INFO - Scheduler started
2021-01-31 18:39:50,153 - root - INFO - Using NetworkManagerMonitor NetworkStatusMonitor implementation.
[...]
```
I guess that the warnings about the platform can be ignored. Seems to be an issue at my end.

Could you please update the license? It seems to be [`gpl3Only`](https://github.com/borgbase/vorta/blob/master/setup.cfg#L17).
