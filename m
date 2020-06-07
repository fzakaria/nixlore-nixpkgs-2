From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sun, 07 Jun 2020 14:24:30 +0000
Message-ID: <89388.c640226662@nixpkgs.nixlore.dev>
In-Reply-To: <89388@nixpkgs.nixlore.dev>
References: <89388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89388#issuecomment-640226662
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mplayer now fails with
```
/nix/store/klg7ribk7f834yb0hn1fxs6653wzlncb-binutils-2.31.1/bin/ld: sub/font_load_ft.o: undefined reference to symbol 'FT_Get_Glyph'
/nix/store/klg7ribk7f834yb0hn1fxs6653wzlncb-binutils-2.31.1/bin/ld: /nix/store/xvr907jajxllac8lygj6w0bkvwi84nfp-freetype-2.10.2/lib/libfreetype.so.6: error adding symbols: DSO missing from command line
collect2: error: ld returned 1 exit status
make: *** [Makefile:747: mplayer] Error 1
builder for '/nix/store/8wq1r408xl9wynyn4gc2b1kgvg52i3i7-mplayer-1.4.drv' failed with exit code 2
```
https://hydra.nixos.org/build/121519361
