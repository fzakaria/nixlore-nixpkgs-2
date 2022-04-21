From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chntpw: Fix build on macos
Date: Thu, 21 Apr 2022 13:16:03 +0000
Message-ID: <169560.c1105193311@nixpkgs.nixlore.dev>
In-Reply-To: <169560@nixpkgs.nixlore.dev>
References: <169560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169560#issuecomment-1105193311
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

chntpw has a _lot_ of bugs that cause this to not really work. Debian has a ton of patches to fix a lot of those bugs: https://salsa.debian.org/debian/chntpw/-/tree/4d2a2fad17d7a28acbbed06e49b6dcec30006198/debian/patches

Building with them fixes a lot of the issues I'm seeing. I'll try to integrate them here.
