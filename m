From: "lycheese" <lycheese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client segmentation fault on nixos-unstable
Date: Mon, 12 Apr 2021 21:20:54 +0000
Message-ID: <119029.c818245842@nixpkgs.nixlore.dev>
In-Reply-To: <119029@nixpkgs.nixlore.dev>
References: <119029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119029#issuecomment-818245842
X-GitHub-Login: lycheese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > giving me an error that my path is not a flake.
> 
> oh right, it would be `nix build nixpkgs#nextcloud-client --rebuild`, when outside of the tree

The command worked, but when following the result link and executing bin/nextcloud it still throws a segmentation error.
