From: "leonardp" <leonardp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensons: no desktop icons
Date: Fri, 14 Jan 2022 12:29:30 +0000
Message-ID: <154944.c1013077655@nixpkgs.nixlore.dev>
In-Reply-To: <154944@nixpkgs.nixlore.dev>
References: <154944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154944#issuecomment-1013077655
X-GitHub-Login: leonardp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this.
The systemd journal shows (once every second):
```
Jan 14 13:26:38 hostname .gnome-shell-wr[2956]: Desktop Icons: Neo: 
(gjs:17809): Gjs-CRITICAL **: 13:26:38.451: JS ERROR: TypeError: Prefs.nautilusSettings is null
DesktopManager@/run/current-system/sw/share/gnome-shell/extensions/desktopicons-neo@darkdemon/desktopManager.js:114:9
@/run/current-system/sw/share/gnome-shell/extensions/desktopicons-neo@darkdemon/desktopicons-neo.js:90:26

(gjs:17809): Gjs-CRITICAL **: 13:26:38.451: Script /run/current-system/sw/share/gnome-shell/extensions/desktopicons-neo@darkdemon/desktopicons-neo.js threw an exception

```
