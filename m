From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-media-sdk: 21.2.0 -> 21.2.2
Date: Thu, 17 Jun 2021 00:22:00 +0000
Message-ID: <127049.r685767546@nixpkgs.nixlore.dev>
In-Reply-To: <127049@nixpkgs.nixlore.dev>
References: <127049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127049#pullrequestreview-685767546
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/127049

6 packages marked as broken and skipped:
libsForQt512.kdenlive libsForQt512.soundkonverter libsForQt514.kdenlive libsForQt514.soundkonverter python38Packages.rl-coach python39Packages.rl-coach

1 package failed to build:
python39Packages.baselines

25 packages built:
MIDIVisualizer ffmpeg-full handbrake intel-media-sdk libsForQt5.kdenlive soundkonverter liquidsoap manim olive-editor printrun python38Packages.baselines python38Packages.gym python38Packages.moderngl-window python38Packages.pydub python38Packages.pyglet python38Packages.pytmx python38Packages.roboschool python39Packages.gym python39Packages.moderngl-window python39Packages.pydub python39Packages.pyglet python39Packages.pytmx python39Packages.roboschool restream webcamoid
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
