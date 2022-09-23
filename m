From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron apps: fix wayland window decorations
Date: Fri, 23 Sep 2022 19:37:47 +0000
Message-ID: <192659.c1256603562@nixpkgs.nixlore.dev>
In-Reply-To: <192659@nixpkgs.nixlore.dev>
References: <192659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192659#issuecomment-1256603562
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pinging the maintainers: @eadwu @Synthetica9 @maxeaubrey @bobby285271

You don't need to ping them, ofborg does that already.

> This PR only patches vscode but maybe it would make sense to apply this patch to all other pkgs using `NIXOS_OZONE_WL`.

Can we do ``--enable-features=UseOzonePlatform,WaylandWindowDecorations`` ?
