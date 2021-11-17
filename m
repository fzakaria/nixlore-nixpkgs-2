From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: create a libretro maintainers team?
Date: Wed, 17 Nov 2021 15:33:08 +0000
Message-ID: <146402.c971694761@nixpkgs.nixlore.dev>
In-Reply-To: <146402@nixpkgs.nixlore.dev>
References: <146402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146402#issuecomment-971694761
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this would be good.

Our current `retroarch` derivation also has many issues:
- Can't upgrade to latest version because of an issue: https://github.com/NixOS/nixpkgs/pull/146295#issuecomment-971536194
- There are no core metadata (e.g.: https://github.com/libretro/libretro-super/blob/master/dist/info/mame_libretro.info). This is probably related to the issue above
- There are no assets by default (needs to download it using `Update Assets`, not really the way we do it on Nix)
- Before #146295 it was quite a while since the last bump of libretro cores (the last one was 2020-03-06)
