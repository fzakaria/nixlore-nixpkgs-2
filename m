From: "arcayr" <arcayr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teams-for-linux: 1.2.8 -> 1.3.2
Date: Thu, 07 Sep 2023 07:00:08 +0000
Message-ID: <249081.c1709584593@nixpkgs.nixlore.dev>
In-Reply-To: <249081@nixpkgs.nixlore.dev>
References: <249081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249081#issuecomment-1709584593
X-GitHub-Login: arcayr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dschrempf the wonders of it being ~~turtles~~ chromium all the way down - some/all/most? of chromium's flags are supported even if they're not explicitly listed e.g., `--enable-logging`, which does entirely different things to our `--appLogLevels`. in the case above i was running:

```
teams-for-linux  --clearStorage --appLogLevels=debug --disable-gpu-compositing --enable-logging --enable-wayland-ime
```

which admittedly has a bunch of stuff not to do with my original comment, but that was only because i was testing every permutation before confirming. 😎
