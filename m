From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screensharing support in Wayland with Chromium/Chrome (tracking issue)
Date: Fri, 01 Jul 2022 17:13:22 +0000
Message-ID: <91218.c1172556174@nixpkgs.nixlore.dev>
In-Reply-To: <91218@nixpkgs.nixlore.dev>
References: <91218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91218#issuecomment-1172556174
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two problems in `chromium` have been fixed recently https://bugs.chromium.org/p/chromium/issues/detail?id=1333304
The first will be in 105, the second hopefully soon afterwards.

There is still at least another issue regarding screencast that however is with `mutter` https://gitlab.gnome.org/GNOME/mutter/-/issues/1913
It seems to manifest itself only with specific resolutions (e.g. 3440x1440) and with programs using DMA-BUF, such as `chromium` and `obs-studio`.
