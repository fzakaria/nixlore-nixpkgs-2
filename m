From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] use subcommands in plugin updaters
Date: Sun, 09 Apr 2023 11:49:15 +0000
Message-ID: <223164.c1501110009@nixpkgs.nixlore.dev>
In-Reply-To: <223164@nixpkgs.nixlore.dev>
References: <223164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223164#issuecomment-1501110009
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@figsoda this should be fixed. To sum up, the only effective change right now is instead do doing `update.py --add XXX` is that you should now run `update.py add`. The endgame is more ambitious but let's break stuff after the nixos release and not right before. Also I can't help but feel like we are recreating some abstraction over lockfiles. I feel like we should do it differently (more integration with nix-update or flakes or I dunno) but this should be adressed later.
