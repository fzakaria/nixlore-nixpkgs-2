From: "Anomalocaridid" <Anomalocaridid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pysolfc: 2.16.0 -> 2.20.1
Date: Fri, 30 Jun 2023 16:12:24 +0000
Message-ID: <240599.rc1248050844@nixpkgs.nixlore.dev>
In-Reply-To: <240599.rc1247782888@nixpkgs.nixlore.dev>
References: <240599@nixpkgs.nixlore.dev> <240599.rc1247782888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240599#discussion_r1248050844
X-GitHub-Login: Anomalocaridid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/pysolfc/default.nix b/pkgs/games/pysolfc/default.nix
> @@ -3,18 +3,23 @@
> [...]
>    };
>  
>    cardsets = fetchzip {
>      url = "https://versaweb.dl.sourceforge.net/project/pysolfc/PySolFC-Cardsets/PySolFC-Cardsets-2.1/PySolFC-Cardsets-2.1.tar.bz2";
>      sha256 = "sha256-0ji6jY7zJFaaaJdInaULKUou+u934RMzYjxVDGVHbE0=";
>    };
>  
> +  music = fetchzip {

Not as far as I understand. The tarball containing the music has a COPYING file containing the GPL 2.0 and each track has a COPYRIGHT file in the same directory that says it's distributed under the GPL with the author's permission.

Here's an example of the latter. They all say pretty much the same thing, but differ in track name and year of copyright.
```

Astral_Dreams.it
-----------------
  Copyright (C) 1998 Carl Larsson (aka Nightbeat)
  <nightbeat@traxinspace.com>
  http://hem.passagen.se/dachande/

  Distributed under the GNU GPL by permission of the author.

```
