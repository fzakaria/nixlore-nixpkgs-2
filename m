From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/gnome3: launch gnome-shell wayland with RT scheduling"
Date: Wed, 30 Sep 2020 18:55:56 +0000
Message-ID: <99147.c701580108@nixpkgs.nixlore.dev>
In-Reply-To: <99147@nixpkgs.nixlore.dev>
References: <99147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99147#issuecomment-701580108
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also can't reproduce one of the bugs for TZDIR https://github.com/NixOS/nixpkgs/issues/86730#issuecomment-701579385. This could either mean, this actually is working as expected since we know that LD_LIBRARY_PATH is going to be dropped by design, or that it's just broken (or my setup isn't correct) and why I can't reproduce.
