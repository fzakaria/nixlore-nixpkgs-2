From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 28.0.3 (additional to 27.x)
Date: Sun, 09 Oct 2022 00:47:50 +0000
Message-ID: <194578.c1272423262@nixpkgs.nixlore.dev>
In-Reply-To: <194578@nixpkgs.nixlore.dev>
References: <194578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194578#issuecomment-1272423262
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 194578` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- obs-studio-plugins.obs-backgroundremoval
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-websocket

  8 packages built:

- libajantv2
- librist
- obs-studio
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-nvfbc
- obs-studio-plugins.obs-vkcapture
- obs-studio-plugins.wlrobs

As of https://github.com/NixOS/nixpkgs/commit/539dfbc47c82562d6d9c99cd74b864d554aa41ee:
```console
$ obs --verbose |grep "Qt Version"
info: Qt Version: 5.15.5 (runtime), 5.15.5 (compiled)
```
