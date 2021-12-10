From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild is doing something bizarre if I run it from /run/opengl-driver/lib
Date: Fri, 10 Dec 2021 13:46:31 +0000
Message-ID: <144811.c990987421@nixpkgs.nixlore.dev>
In-Reply-To: <144811@nixpkgs.nixlore.dev>
References: <144811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144811#issuecomment-990987421
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to reproduce this bug today, and now I can't fix my system even with `nix-collect-garbage -d`. Really annoying.

CC @jonringer @edolstra 

Edit: this seems to work fine: https://github.com/NixOS/nixpkgs/issues/93694#issuecomment-983383092. Still if this is affecting more people we should have some fix.
