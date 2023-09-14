From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-studio: fix script plugin path
Date: Thu, 14 Sep 2023 16:21:43 +0000
Message-ID: <249337.c1719764351@nixpkgs.nixlore.dev>
In-Reply-To: <249337@nixpkgs.nixlore.dev>
References: <249337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249337#issuecomment-1719764351
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have tested this and can confirm it fixes script loading (tested with the `clock-source.lua` that comes with OBS). [`6380f7a`](https://github.com/NixOS/nixpkgs/pull/249337/commits/6380f7a45c776731c4117921ecddd594bf353538) appears to be spurious (presumably it was either included by mistake, or you were intending on adding yourself to `meta.maintainers`). If that gets fixed, I'm happy for this to get merged!
