From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] nixos/xdg-portals: add portals to systemPackages
Date: Mon, 21 Feb 2022 15:29:40 +0000
Message-ID: <161139.c1046998756@nixpkgs.nixlore.dev>
In-Reply-To: <161139@nixpkgs.nixlore.dev>
References: <161139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161139#issuecomment-1046998756
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried this branch locally on KDE with wayland:
 - screen share with Firefox works (tested on jit.si),
 - screen capture with OBS works.

This change fixes a bug in the configuration of 21.11.  Can we merge this, please?

P.S. If anyone else wants to try this branch, be aware that hydra is lagging behind release-21.11 at the moment, so you may end up building a bunch of packages like Firefox locally.
