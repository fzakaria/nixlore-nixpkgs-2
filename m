From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: use modern video drivers
Date: Mon, 01 Feb 2021 17:29:34 +0000
Message-ID: <111551.r580594538@nixpkgs.nixlore.dev>
In-Reply-To: <111551@nixpkgs.nixlore.dev>
References: <111551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111551#pullrequestreview-580594538
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> Not sure maybe @primeos (at least my brain associates him with opengl and such)?

I maintain Mesa (OpenGL drivers, etc.) but I've switched from X11 to Wayland so I'm a bit out of the loop regarding our X11 stuff. The diff LGTM though.

Maybe @vcunat could handle this (based on the Git history and also maintains Mesa)?
If not then maybe `@edolstra @aszlig @Ma27 @shlevy @FRidh`
(`git shortlog -sne nixos/modules/services/x11/xserver.nix`)

Reviewed-by: primeos <primeos@users.noreply.github.com>
