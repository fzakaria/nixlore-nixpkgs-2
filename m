From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphinEmuMaster: 5.0-14002 -> 5.0-15260
Date: Mon, 11 Oct 2021 01:27:04 +0000
Message-ID: <140947.c939602256@nixpkgs.nixlore.dev>
In-Reply-To: <140947@nixpkgs.nixlore.dev>
References: <140947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140947#issuecomment-939602256
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

trying to run a game (under sway, xwayland via `QT_QPA_PLATFORM=xcb`) seems to crash with
```
[...]
libpng warning: iCCP: known incorrect sRGB profile
libpng warning: iCCP: known incorrect sRGB profile
libpng warning: iCCP: known incorrect sRGB profile
WARNING: lavapipe is not a conformant vulkan implementation, testing use only.
The X11 connection broke (error 4). Did the X11 server die?
terminate called without an active exception
Aborted (core dumped)
```
this happens on the current version of dolphin on my system too, though, so i'm not sure what's going on. i don't currently have the resources to look into the issue.
