From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pwgen_secure: fix missing words.txt
Date: Thu, 24 Feb 2022 22:17:02 +0000
Message-ID: <161585.c1050317970@nixpkgs.nixlore.dev>
In-Reply-To: <161585@nixpkgs.nixlore.dev>
References: <161585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161585#issuecomment-1050317970
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @LunNova: github:nixos/nixpkgs/5a91b5d84bb1ca505d0503dc3d06bc3e7307368c#spwgen
> 
> Nice, thanks! =D Didn't think of that, d'uh.

Hmm... can't get it to work =/
```
[2022-02-24 23:14:44] 0 x10an14@home-desktop:~
-> $ nix run github:peterhoeg/nixpkgs/5a91b5d84bb1ca505d0503dc3d06bc3e7307368c#spwgen w
error: cannot find flake attribute 'github:peterhoeg/nixpkgs/5a91b5d84bb1ca505d0503dc3d06bc3e7307368c#spwgen'
[2022-02-24 23:15:27] 1 x10an14@home-desktop:~
-> $ nix run github:nixos/nixpkgs/5a91b5d84bb1ca505d0503dc3d06bc3e7307368c#spwgen
error: cannot find flake attribute 'github:nixos/nixpkgs/5a91b5d84bb1ca505d0503dc3d06bc3e7307368c#spwgen'
[2022-02-24 23:16:24] 1 x10an14@home-desktop:~
-> $
```

EDIT:
Idiot brain me managed to put two and two together now...
>@LunNova: edit: That's not the problem, spwgen isn't the right attr. It's at pwgen-secure.

I have no idea how to reference a binary inside a package with `nix run`... =/
