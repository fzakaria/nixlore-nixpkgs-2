From: "lycheese" <lycheese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client segmentation fault on nixos-unstable
Date: Sat, 08 May 2021 14:06:40 +0000
Message-ID: <119029.c835377516@nixpkgs.nixlore.dev>
In-Reply-To: <119029@nixpkgs.nixlore.dev>
References: <119029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119029#issuecomment-835377516
X-GitHub-Login: lycheese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Running `nix-shell --pure -p strace nextcloud --run 'strace -fte trace=file nextcloud'` showed [...]
> 
> That should probably be
> 
> > Running `nix-shell --pure -p strace nextcloud-client --run 'strace -fte trace=file nextcloud'` showed [...]
> 
> (package `nextcloud-client`, not `nextcloud`)

You are totally right. Fixed.
