From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sndio: use multiple outputs
Date: Mon, 12 Oct 2020 08:26:46 +0000
Message-ID: <100197.c706966017@nixpkgs.nixlore.dev>
In-Reply-To: <100197@nixpkgs.nixlore.dev>
References: <100197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100197#issuecomment-706966017
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But sndio is only 460Kb. multiple outputs _can_ cause issues1, and in this case I'm afraid it doesn't worth the risk / benefit.

1: Consider for instance:
```
$ git grep 'fix_pkgconfig_includedir\.patch' pkgs/development/libraries/gstreamer/
```
Though there it's a different build system, but still. See discussion: https://discourse.nixos.org/t/could-weve-implemented-multi-output-packages-better/6597/
