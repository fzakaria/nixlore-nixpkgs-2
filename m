From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-20.09] Add ghc8102BinaryMinimal to stay within hydra limits on aarch64
Date: Tue, 03 Nov 2020 15:03:48 +0000
Message-ID: <102504.c721183674@nixpkgs.nixlore.dev>
In-Reply-To: <102504@nixpkgs.nixlore.dev>
References: <102504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102504#issuecomment-721183674
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, I got some glitch
```
builder for '/nix/store/yzzbli3jy90w2gfiskpqwl34v79dxy18-jailbreak-cabal-1.3.5.drv' failed
  [1 of 1] Compiling Main             ( Setup.hs, /build/Main.o )
  Linking Setup ...
  
  out of memory allocating 1605596214263808 bytes after a total of 18446462599109164456 bytes
  collect2: error: ld returned 1 exit status
```
but it disappeared on retrying, so I expect I'll ignore it.
