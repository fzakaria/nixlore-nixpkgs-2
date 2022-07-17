From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cairo: upstream fix for macOS Big Sur (or newer) quartz crash
Date: Sun, 17 Jul 2022 12:43:31 +0000
Message-ID: <181815.c1186506013@nixpkgs.nixlore.dev>
In-Reply-To: <181815@nixpkgs.nixlore.dev>
References: <181815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181815#issuecomment-1186506013
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't get `xournalpp` to build on macos to test this.

```
/tmp/nix-build-xournalpp-1.1.1.drv-0/source/src/gui/inputdevices/touchdisable/TouchDisableX11.cpp:5:10: fatal error: 'gdk/gdkx.h' file not found
```

Any other applications exhibit the crash?
