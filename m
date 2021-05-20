From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-full: fix darwin build
Date: Thu, 20 May 2021 17:22:31 +0000
Message-ID: <123782.r664667150@nixpkgs.nixlore.dev>
In-Reply-To: <123782@nixpkgs.nixlore.dev>
References: <123782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123782#pullrequestreview-664667150
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/123782

6 packages marked as broken and skipped:
libsForQt512.kdenlive libsForQt512.soundkonverter libsForQt514.kdenlive manim python38Packages.rl-coach python39Packages.rl-coach

1 package failed to build:
liquidsoap

24 packages built:
MIDIVisualizer ffmpeg-full handbrake libsForQt5.kdenlive soundkonverter libsForQt514.soundkonverter olive-editor printrun python38Packages.baselines python38Packages.gym python38Packages.moderngl-window python38Packages.pydub python38Packages.pyglet python38Packages.pytmx python38Packages.roboschool python39Packages.baselines python39Packages.gym python39Packages.moderngl-window python39Packages.pydub python39Packages.pyglet python39Packages.pytmx python39Packages.roboschool restream webcamoid
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
