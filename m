From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc8102Binary: init, enable armv7l
Date: Sat, 26 Sep 2020 14:18:00 +0000
Message-ID: <98656.c699501328@nixpkgs.nixlore.dev>
In-Reply-To: <98656@nixpkgs.nixlore.dev>
References: <98656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98656#issuecomment-699501328
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've tried the build on a Raspberry Pi 4b, aarch64, and it failed with the following error:
> 
> ```
> utils/ghc-cabal/dist-install/build/tmp/ghc-cabal: error while loading shared libraries: libnuma.so.1: cannot open shared object file: No such file or directory
> ```
> 
> I'm not sure what `libnuma.so.1` is.

Thanks for testing, I've managed to provision my Pi4 today so I can try as well now (and possibly fix that as it looks like just a missing patchelf bit).
