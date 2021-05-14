From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/sway: test GPG's pinentry pop-up
Date: Fri, 14 May 2021 11:58:10 +0000
Message-ID: <122877.c841198494@nixpkgs.nixlore.dev>
In-Reply-To: <122877@nixpkgs.nixlore.dev>
References: <122877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122877#issuecomment-841198494
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (that screenshot reminds me, do we want a nice default NixOS wallpaper on Sway?)

A nice wallpaper would be nice but I'd prefer to go with the default NixOS wallpaper (it was on my TODO list for a long time but requires `isNixOS` from #122605 so that we can use the correct path in the default configuration, copy their wallpaper to an additional output and link to that via `/run/current-system/sw/share/wallpaper` or so - I haven't figured out the details yet so feel free to give it a go if you want - it might be a bit tricky to get it right though :o).
