From: "wrenix" <wrenix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions.pop-shell can't pick "Active Hint Color"
Date: Mon, 25 Mar 2024 23:21:56 +0000
Message-ID: <256889.c2019094200@nixpkgs.nixlore.dev>
In-Reply-To: <256889@nixpkgs.nixlore.dev>
References: <256889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256889#issuecomment-2019094200
X-GitHub-Login: wrenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i got that error:
```
Mar 26 00:18:32 localhost main.js[10452]: JS LOG: /home/user/.local/share/gnome-shell/extensions/pop-shell@system76.com
Mar 26 00:18:32 localhost main.js[10452]: JS LOG: /usr/share/gnome-shell/extensions/pop-shell@system76.com
Mar 26 00:18:32 localhost main.js[10452]: JS ERROR: Error: getSettings() can only be called when extension is available
                                          getSettings@file:///run/current-system/sw/share/gnome-shell/extensions/pop-shell@system76.com/color_dialog/main.js:27:15
                                          launch_color_dialog@file:///run/current-system/sw/share/gnome-shell/extensions/pop-shell@system76.com/color_dialog/main.js:40:40
                                          @file:///run/current-system/sw/share/gnome-shell/extensions/pop-shell@system76.com/color_dialog/main.js:65:1
Mar 26 00:18:32 localhost main.js[10452]: Module file:///run/current-system/sw/share/gnome-shell/extensions/pop-shell@system76.com/color_dialog/main.js threw an exception
```
