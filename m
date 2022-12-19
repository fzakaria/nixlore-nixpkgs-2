From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams-for-linux: add libpulseaudio to LD_LIBRARY_PATH
Date: Mon, 19 Dec 2022 18:07:45 +0000
Message-ID: <205790.r1223314458@nixpkgs.nixlore.dev>
In-Reply-To: <205790@nixpkgs.nixlore.dev>
References: <205790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205790#pullrequestreview-1223314458
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~It looks like you need to add `wayland` now manually to the runtime libs (see #206744) and~~ I couldn't seem to actually share my screen without also including `pipewire` in the runtime libs

With that change, this works for me on Sway (and hopefully it works for @aacebedo too)

Edit: `wayland` is now included for electron itself by default after #206978
