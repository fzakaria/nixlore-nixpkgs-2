From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpsd: 3.24 -> 3.25
Date: Sun, 16 Apr 2023 21:08:51 +0000
Message-ID: <211051.c1510488615@nixpkgs.nixlore.dev>
In-Reply-To: <211051@nixpkgs.nixlore.dev>
References: <211051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211051#issuecomment-1510488615
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 211051` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- calligra
- kexi
- libsForQt5.kreport
- plasma5Packages.kreport
- qlandkartegt

  1 package failed to build:

- zombietrackergps

  16 packages built:

- alfred
- digikam
- direwolf
- foxtrotgps
- gpredict
- gpsd
- indi-full
- kstars
- libsForQt5.marble (plasma5Packages.marble)
- libsForQt5.marble.dev (plasma5Packages.marble.dev)
- mepo
- merkaartor
- openwebrx
- openwebrx.dist
- phd2
- viking

zombietrackergps is `meta.broken = true`, not sure why it is not recognized by my nixpkgs-review.
