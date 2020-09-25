From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc8102Binary: init, enable armv7l
Date: Fri, 25 Sep 2020 20:02:06 +0000
Message-ID: <98656.c699127803@nixpkgs.nixlore.dev>
In-Reply-To: <98656@nixpkgs.nixlore.dev>
References: <98656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98656#issuecomment-699127803
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried the build on a Raspberry Pi 4b, aarch64, and it failed with the following error:

~~~
utils/ghc-cabal/dist-install/build/tmp/ghc-cabal: error while loading shared libraries: libnuma.so.1: cannot open shared object file: No such file or directory
~~~

I'm not sure what `libnuma.so.1` is.
