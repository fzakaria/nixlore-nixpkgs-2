From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-full: add librsvg support
Date: Sat, 13 Jun 2020 00:18:34 +0000
Message-ID: <90170.r430091788@nixpkgs.nixlore.dev>
In-Reply-To: <90170@nixpkgs.nixlore.dev>
References: <90170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90170#pullrequestreview-430091788
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
5 packages failed to build:
meguca python27Packages.pytmx python37Packages.pytmx python37Packages.rl-coach python38Packages.pytmx

24 packages built:
ffmpeg-full handbrake hydron kdenlive liquidsoap manim olive-editor printrun python27Packages.gym python27Packages.pydub python27Packages.pyglet python37Packages.baselines python37Packages.gym python37Packages.moderngl-window python37Packages.pydub python37Packages.pyglet python37Packages.roboschool python38Packages.gym python38Packages.moderngl-window python38Packages.pydub python38Packages.pyglet python38Packages.roboschool soundkonverter webcamoid
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
