From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/nix-daemon: fix sandbox-paths option"
Date: Tue, 25 May 2021 09:38:15 +0000
Message-ID: <124237.c847717600@nixpkgs.nixlore.dev>
In-Reply-To: <124237@nixpkgs.nixlore.dev>
References: <124237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124237#issuecomment-847717600
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also I think it was only a partial fix I pushed out in rush, because the second part of it I have in my config does reset the default that Nix initially set.

Anyway, I'm really sorry for pushing a broken fix :c I was rushing too much for release and didn't notice I needed to add another option for it to work properly
