From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/build-support/writers: allow passing ghc arguments in writeHaskell
Date: Tue, 08 Sep 2020 13:22:35 +0000
Message-ID: <97380.c688862384@nixpkgs.nixlore.dev>
In-Reply-To: <97380@nixpkgs.nixlore.dev>
References: <97380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97380#issuecomment-688862384
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> sounds cool. whats you usecase? do you have an example?

* compiling with threaded runtime; unfortunately "-threaded" is still not the default, which can lead to problems with blocking ffi calls.
* setting `-O` levels, e.g. for `xmonad` (default is no optimization, which is good for compile time, but bad otherwise)
* setting `RTS` options and other experimental stuff
