From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] pipewire: 0.3.67 -> 0.3.68
Date: Sat, 08 Apr 2023 20:25:50 +0000
Message-ID: <225022.c1500971618@nixpkgs.nixlore.dev>
In-Reply-To: <225022@nixpkgs.nixlore.dev>
References: <225022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225022#issuecomment-1500971618
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing of interest, it's the same as on `0.3.67` i.e. my current system:
```
Apr 08 22:15:28 chirm systemd[3559]: Started PipeWire Multimedia Service.
Apr 08 22:15:28 chirm pipewire[3882]: mod.rt: Can't find org.freedesktop.portal.Desktop. Is xdg-desktop-portal runnin>
Apr 08 22:15:28 chirm pipewire[3882]: mod.rt: found session bus but no portal
Apr 08 22:15:30 chirm pipewire[3882]: [0:00:26.083367350] [3882]  INFO IPAManager ipa_manager.cpp:143 libcamera is no>
Apr 08 22:15:30 chirm pipewire[3882]: [0:00:26.083589706] [3882]  INFO Camera camera_manager.cpp:299 libcamera v0.0.3
Apr 08 22:18:45 chirm pipewire[3882]: mod.x11-bell: X11 I/O error handler called on display :0
Apr 08 22:18:45 chirm pipewire[3882]: mod.x11-bell: X11 display (:0) has encountered a fatal I/O error
Apr 08 22:18:45 chirm systemd[3559]: Stopping PipeWire Multimedia Service...
Apr 08 22:18:45 chirm systemd[3559]: Stopped PipeWire Multimedia Service.
```
