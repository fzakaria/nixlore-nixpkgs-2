From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spotify-unwrapped: 1.1.26.501.gbe11e53b-15 -> 1.1.42.622.gbd112320-37
Date: Fri, 09 Oct 2020 08:07:00 +0000
Message-ID: <99924.c706036762@nixpkgs.nixlore.dev>
In-Reply-To: <99924@nixpkgs.nixlore.dev>
References: <99924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99924#issuecomment-706036762
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @Ma27! That's a very confusing interface, but it does the trick.

I fixed the libdrm issue in 03ccf40, but now there's a new one:
```
[nix-shell:~/dev/nixpkgs]$ spotify 
/nix/store/lrqra654hqrk7hdghlhpvzkgnxv0mx1b-spotify-1.1.42.622.gbd112320-37/bin/.spotify-wrapped: error while loading shared libraries: libgbm.so.1: cannot open shared object file: No such file or directory
```
but unfortunately I wasn't able to find `libgbm`: https://search.nixos.org/packages?show=libdrm&query=libgbm&from=0&size=30&sort=relevance&channel=unstable.
