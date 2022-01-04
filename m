From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.6.1 -> 1.7
Date: Tue, 04 Jan 2022 15:30:27 +0000
Message-ID: <151902.c1004908469@nixpkgs.nixlore.dev>
In-Reply-To: <151902@nixpkgs.nixlore.dev>
References: <151902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151902#issuecomment-1004908469
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sounds perfect for unstable.

While nixos unstable _is_ a rolling-release distro, in my experience it is also one of the most stable rolling-release distros out there. I'd like to avoid knowingly breaking things if I can avoid it.

>  It doesn't sound like I'll be affected by any of the unfortunate chromium issues. [...] Gotta get DRM leasing for VR headsets. 

Haha yeah I guess I'm biased towards the chromium issue because I use a lot of electron-based apps and have a mixed-scaling setup, which isn't great with XWayland so I use as many wayland-native apps as I can get away with :P

> Let me see if I can figure out how to apply patches 😉 

The problem is that we don't build a lot of the electron apps ourselves, but grab pre-built binaries for them, so it would be difficult to patch those.
