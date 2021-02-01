From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] libav: mark as insecure
Date: Mon, 01 Feb 2021 17:21:58 +0000
Message-ID: <111330.c771018533@nixpkgs.nixlore.dev>
In-Reply-To: <111330@nixpkgs.nixlore.dev>
References: <111330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111330#issuecomment-771018533
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda using `mkDerivation` instead of `stdenv.mkDerivation` makes `keyfinder` run.

Unfortunately, even though I tried a variety of things, such as all versions of `ffmpeg`, and some minimal patching to fix the initial errors, I could not get it to compile against `ffmpeg` without having to invest more time than I care to.

There is an [open issue about it upstream](https://github.com/ibsh/is_KeyFinder/issues/110), so I added a further comment there.  I say this one gets let go as you suggested.
