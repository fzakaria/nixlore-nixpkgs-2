From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa doesn't seem to be installing libva_mesa_drv (aka, hardware-accel'd video decode on radeonsi isn't enabled)
Date: Sat, 22 Jan 2022 02:28:54 +0000
Message-ID: <156125.c1019020862@nixpkgs.nixlore.dev>
In-Reply-To: <156125@nixpkgs.nixlore.dev>
References: <156125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156125#issuecomment-1019020862
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's just a matter of adding `pkgs.mesa.drivers` to `hardware.opengl.extraPackages`.

I'll update the wiki.
