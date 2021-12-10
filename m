From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild is doing something bizarre if I run it from /run/opengl-driver/lib
Date: Fri, 10 Dec 2021 05:39:11 +0000
Message-ID: <144811.c990633740@nixpkgs.nixlore.dev>
In-Reply-To: <144811@nixpkgs.nixlore.dev>
References: <144811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144811#issuecomment-990633740
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've encountered several very confused people on the discord server having this same problem. It's rather frustrating as it's very unintuitive that the pwd should make any difference at all, AND the problem persists (bug #93694) until you manually remove the bad generation. At the very least, we really should fix #93694 (and similar for other bootloaders, if it shows up for them too) so that this becomes a (mostly) transient problem instead of a nightmare.
