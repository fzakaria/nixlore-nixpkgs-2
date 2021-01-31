From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evolution, epiphany: Webkitgtk bubblewrapper crashes when LD_LIBRARY path points into /run/current-system/** (the case on a pipewire system with jack emulation)
Date: Sun, 31 Jan 2021 10:53:52 +0000
Message-ID: <110468.c770362878@nixpkgs.nixlore.dev>
In-Reply-To: <110468@nixpkgs.nixlore.dev>
References: <110468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110468#issuecomment-770362878
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is due to me using `pipewire` instead of pulseaudio, using pipewire outputs
```
bwrap: Can't mkdir parents for /run/current-system/sw/lib/pipewire: No such file or directory
```
when starting epiphany or evolution.
