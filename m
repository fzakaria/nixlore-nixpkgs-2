From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld.so: $LIB dynamic linking tokens expand to lib instead of lib32 on 32bit
Date: Fri, 07 May 2021 16:33:37 +0000
Message-ID: <101597.c834601609@nixpkgs.nixlore.dev>
In-Reply-To: <101597@nixpkgs.nixlore.dev>
References: <101597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101597#issuecomment-834601609
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But for our `i686-linux` stdenv the default installation path is `$out/lib` and no `lib32` directory exists in there.  That sounds consistent to me; am I missing something?

EDIT: I mean, I can imagine it _all_ changed, but I'd expect that to have quite non-trivial consequences and thus need substantial motivation.
