From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warpd: fix wayland build
Date: Thu, 20 Oct 2022 08:35:52 +0000
Message-ID: <196897.c1285147246@nixpkgs.nixlore.dev>
In-Reply-To: <196897@nixpkgs.nixlore.dev>
References: <196897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196897#issuecomment-1285147246
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a note, just as I was preparing this PR, upstream added runtime platform detection and consolidated X11 and Wayland support into a single binary, with build-time options to disable either. This change isn't in a tagged release yet though.
Considering that I'd be happy with not adding `warpd-wayland` to the top level, as long as the main `warpd` package enables both X11 and Wayland support by default.

There's also the question of macOS support which is present in upstream but I have no way to test it.
