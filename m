From: "sinanmohd" <sinanmohd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/seatd: init
Date: Thu, 14 Sep 2023 03:19:52 +0000
Message-ID: <251162.c1718703909@nixpkgs.nixlore.dev>
In-Reply-To: <251162@nixpkgs.nixlore.dev>
References: <251162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251162#issuecomment-1718703909
X-GitHub-Login: sinanmohd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice!
> 
> Related: do you know if Hyprland needs the `LIBSEAT_BACKEND` environment variable set as well? It looks that way, according to some forums.

no need to specify LIBSEAT_BACKEND for seatd, seatd the library by default tries to open seat using seatd.

1. https://git.sr.ht/~kennylevinsen/seatd/tree/master/item/libseat/libseat.c#L67
2. https://git.sr.ht/~kennylevinsen/seatd/tree/master/item/libseat/libseat.c#L18
