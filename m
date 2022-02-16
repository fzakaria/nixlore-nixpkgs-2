From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screensharing support in Wayland with Chromium/Chrome (tracking issue)
Date: Wed, 16 Feb 2022 20:15:50 +0000
Message-ID: <91218.c1042133551@nixpkgs.nixlore.dev>
In-Reply-To: <91218@nixpkgs.nixlore.dev>
References: <91218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91218#issuecomment-1042133551
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Under sway 1.7 (nixos-unstable) with `xdg.portal.wlr` I am able to share my screen under both FF and `NIXOS_OZONE_WL=1 chromium`. One gotcha that may be confusing people is that xdpw looks in the env for a screen chooser (slurp, wofi, etc). If slurp is present, it's necessary to click in the desired output to start the stream, see https://github.com/emersion/xdg-desktop-portal-wlr/issues/121
