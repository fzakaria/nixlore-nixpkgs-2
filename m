From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyudev: depend on udev instead of systemd
Date: Thu, 24 Mar 2022 09:25:28 +0000
Message-ID: <161012.c1077413576@nixpkgs.nixlore.dev>
In-Reply-To: <161012@nixpkgs.nixlore.dev>
References: <161012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161012#issuecomment-1077413576
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I will double-check this using a laptop (which has a libinput-compatible trackpad) tomorrow.

Just remembered I have another device with a touchpad.  I have verified that `libinput-measure-touchpad-size` works correctly now.

```
/nix/store/n83xjs4nl2nh8h9j7wncxy4krhnmx511-libinput-1.19.1-bin/libexec/libinput/libinput-measure-touchpad-size 96x545
Using "Atmel maXTouch Touchpad": /dev/input/event5
Kernel specified touchpad size: 96.0x54.0mm
User specified touchpad size:   96.0x545.0mm

Kernel axis range:   x [   0..1920], y [   0..1080]
Detected axis range: x [  36..1890], y [  22..1051]

Move one finger along all edges of the touchpad
until the detected axis range stops changing.
+------------------------------+
|                              |
|                              |
|             O                |
|                              |
|                              |
|                              |
+------------------------------+
     Press Ctrl+C to stop
```
