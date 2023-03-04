From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale-systray: init at 2022-10-19
Date: Sat, 04 Mar 2023 17:32:58 +0000
Message-ID: <219502.c1454814997@nixpkgs.nixlore.dev>
In-Reply-To: <219502@nixpkgs.nixlore.dev>
References: <219502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219502#issuecomment-1454814997
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The check would fail because it can't connect to the display.

```
running tests

(tailscale-systray:2036): Gtk-WARNING **: 17:32:18.512: cannot open display: 
error: builder for '/nix/store/sz7h333fv8gfs9nsn7mgrjqp5zdq7q4z-tailscale-systray-2022-10-19.drv' failed with exit code 1;
       last 10 log lines:
       > go: downloading github.com/oxtoacart/bpool v0.0.0-20190530202638-03653db5a59c
       > go: downloading github.com/getlantern/hidden v0.0.0-20201229170000-e66e7f878730
       > go: downloading github.com/getlantern/errors v1.0.1
       > go: downloading github.com/getlantern/ops v0.0.0-20200403153110-8476b16edcd6
       > go: downloading github.com/getlantern/context v0.0.0-20190109183933-c447772a6520
       > go: downloading github.com/getlantern/hex v0.0.0-20190417191902-c6586a6fe0b7
       > go: downloading github.com/go-stack/stack v1.8.1
       > running tests
       >
       > (tailscale-systray:2036): Gtk-WARNING **: 17:32:18.512: cannot open display:
       For full logs, run 'nix log /nix/store/sz7h333fv8gfs9nsn7mgrjqp5zdq7q4z-tailscale-systray-2022-10-19.drv'.
```
