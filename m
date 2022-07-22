From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] popcorntime: init at 0.4.9
Date: Fri, 22 Jul 2022 13:27:54 +0000
Message-ID: <168121.c1192574723@nixpkgs.nixlore.dev>
In-Reply-To: <168121@nixpkgs.nixlore.dev>
References: <168121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168121#issuecomment-1192574723
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's where the script is useful:
```
$ runhaskell broken-dlopen.hs < trace.txt

ld.so.cache
  /nix/store/mhhlymrg2m70r8h94cwhv2d7a0c8l7g6-glibc-2.34-210/etc/ld.so.cache
```
I don't know if it's the only problem or if it's a problem at all, but `ld.so.cache` seems to be missing (and that's the only thing the script is catching). Hope this helps :)
