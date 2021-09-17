From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma-desktop: add missing dependency xf86inputlibinput for mouse settings
Date: Fri, 17 Sep 2021 20:34:03 +0000
Message-ID: <137899.c922065704@nixpkgs.nixlore.dev>
In-Reply-To: <137899@nixpkgs.nixlore.dev>
References: <137899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137899#issuecomment-922065704
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxalica for some reason now i get 
```
-- The following features have been enabled:

 * XCB-XKB, Required for building kcm/keyboard
 * libxft, X FreeType interface library required for font installation
 * Synaptics, Synaptics libraries are needed for the synaptics touchpad KCM
 ```
 
 but at a revision before this issue started i got 
 ```
 
-- The following features have been enabled:

 * XCB-XKB, Required for building kcm/keyboard
 * libxft, X FreeType interface library required for font installation
 * Evdev, Evdev driver headers needed for mouse KCM
 * Synaptics, Synaptics libraries needed for touchpad KCM
 * XorgServer, XServer header needed for touchpad KCM (X11 backend)
 * XorgLibinput, Libinput driver headers needed for mouse and touchpad KCM
 ```
