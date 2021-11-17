From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] retroarch: 1.8.5 -> 1.9.2
Date: Wed, 17 Nov 2021 03:46:02 +0000
Message-ID: <146295.c971147970@nixpkgs.nixlore.dev>
In-Reply-To: <146295@nixpkgs.nixlore.dev>
References: <146295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146295#issuecomment-971147970
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with Xbox One Controller (needs manual configuration, but works afterwards).

Tested emulators:
- bsnes-mercury-accuracy
- desmume
- desmume2015
- fbalpha2012
- fbneo (~~segfault~~)
- gambatte
- genesis-plus-gx
- mame2010
- mednafen_gba
- mednafen_pce
- mednafen_psx (needs BIOS, but seems to work fine)
- mednafen_snes
- mednafen_wsan
- mgba
- mupen64-plus-next
- parallei-n64
- pcsx_rearmed
- quicknes
- sms-plus
- snes9x
- snes9x2002
- snes9x2005
- snes9x2010
- vba_next

So I tested many emulators and ~~except for fbneo~~ everything seems to work fine. I think this is ready to be reviewed.

Edit: fbneo works too, the issue was my romset. With a proper rom it did work.
