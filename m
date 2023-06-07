From: "benwbooth" <benwbooth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: insync does not start
Date: Wed, 07 Jun 2023 13:10:28 +0000
Message-ID: <236365.c1580785401@nixpkgs.nixlore.dev>
In-Reply-To: <236365@nixpkgs.nixlore.dev>
References: <236365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236365#issuecomment-1580785401
X-GitHub-Login: benwbooth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the output:
```
Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
xkbcommon: ERROR: failed to add default include path /usr/share/X11/xkb
xkbcommon: ERROR: failed to add default include path /usr/share/X11/xkb
```

If I try `QT_QPA_PLATFORM=wayland insync start --no-daemon --debug 0`, i get:
```
Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
Using Wayland-EGL
xkbcommon: ERROR: failed to add default include path /usr/share/X11/xkb
```
