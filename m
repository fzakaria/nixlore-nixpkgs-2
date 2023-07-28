From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fio: fix cross-compilation
Date: Fri, 28 Jul 2023 06:30:48 +0000
Message-ID: <245793.c1655107108@nixpkgs.nixlore.dev>
In-Reply-To: <245793@nixpkgs.nixlore.dev>
References: <245793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245793#issuecomment-1655107108
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized i typo'ed `makeFlages` as `makeFLags` (and it worked). I think it's enough to use `$CC` already set by `stdenv.cc`.

I left only `configurePlatforms = [ ];`, which is enough.
