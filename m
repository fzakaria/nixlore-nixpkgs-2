From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: twemoji-color-font: Use release tarball font instead of building from source to reduce build times?
Date: Tue, 15 Sep 2020 01:01:27 +0000
Message-ID: <97871.c692397516@nixpkgs.nixlore.dev>
In-Reply-To: <97871@nixpkgs.nixlore.dev>
References: <97871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97871#issuecomment-692397516
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  edit: or I could Increase the timeout >:)

I think in practice this is still not going to address the root issue that the calling of inkscape is highly inefficient.
Hehe, I bet nix being content addressed would make a lot of us much happier with not having to rebuild stuff pointlessly.
