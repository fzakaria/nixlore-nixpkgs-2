From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus: does not build reproducibly
Date: Sun, 02 Nov 2025 16:48:03 +0000
Message-ID: <230290.c3478098595@nixpkgs.nixlore.dev>
In-Reply-To: <230290@nixpkgs.nixlore.dev>
References: <230290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230290#issuecomment-3478098595
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The upstream issue suggests the issue may be related to nondeterminism in whether the build uses the valac-generated source files from the release tarball or not. Perhaps an improvement would be to always rebuild these ourselves (perhaps even using the git source as source instead of the release tarball).

Hmm, if actually AFAICS we *are* building from GitHub

> Even then, valac might not be deterministic (e.g. https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=802528)

This might still be biting us, of course.
