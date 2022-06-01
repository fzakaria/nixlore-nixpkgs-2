From: "PlumpMath" <PlumpMath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] nbb: init at 0.5.103
Date: Wed, 01 Jun 2022 04:11:02 +0000
Message-ID: <173452.c1143096453@nixpkgs.nixlore.dev>
In-Reply-To: <173452@nixpkgs.nixlore.dev>
References: <173452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173452#issuecomment-1143096453
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I don't know how to load the installed nodePackages if I use something in particular. If you install nix as a user (including node2nix), everything is gathered under ~/.nix-profile/lib/node_modules.
> 
> 
> 
> WDYM? Does the program require some node packages to run on itself or do you want to load some node_modules for your workload?

It's nothing. I was using node2nix with c dependencies like zeromq (node-gyp?) and didn't know much, so I was just frustrated. Its fixed now, but i dont know why. And of course, it seems to have nothing to do with nbb.

For now, I just want to upload other things as soon as this nbb goes up.
