From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 'Teamviewer' terminated by Segmentation fault (core dumped)
Date: Wed, 22 Dec 2021 19:49:16 +0000
Message-ID: <151784.c999823743@nixpkgs.nixlore.dev>
In-Reply-To: <151784@nixpkgs.nixlore.dev>
References: <151784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151784#issuecomment-999823743
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@khrj Can you provide the version of both the client and server `$ teamviewer --version`? Are you able to reproduce using a nixos client of the same version (e.g.: from a vm) to the nixos server?
I am running on 21.05 myself and had no issue whatsoever connecting to a windows server from nixos ~~and the reverse~~ last time I checked.

UPDATE:

I just retested the window to nixos 21.05 case and indeed I can confirm the observed segmentation fault.  Windows side version is `15.22.3`, nixos version is `15.22.3` as well.
