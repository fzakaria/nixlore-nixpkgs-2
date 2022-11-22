From: "necauqua" <necauqua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starsector: fix jvm compatibility, startup crashes and sound, add passthru.updateScript
Date: Tue, 22 Nov 2022 13:57:29 +0000
Message-ID: <181422.c1323719041@nixpkgs.nixlore.dev>
In-Reply-To: <181422@nixpkgs.nixlore.dev>
References: <181422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181422#issuecomment-1323719041
X-GitHub-Login: necauqua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

well if you install it with `nix profile`/`nix-env` the .nix-profile folder (where the bin folder is) gets a bunch of linked jars and so on from starsector.

My guess is that if you install it system-wide it happens somewhere else - like `/run/current-system/sw` maybe, not sure, wherever stuff from `$out` is linked to
