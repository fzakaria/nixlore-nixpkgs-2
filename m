From: "sebkur" <sebkur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] briar-desktop: use tor binary shipped by upstream
Date: Fri, 28 Jul 2023 17:51:00 +0000
Message-ID: <245398.c1656103270@nixpkgs.nixlore.dev>
In-Reply-To: <245398@nixpkgs.nixlore.dev>
References: <245398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245398#issuecomment-1656103270
X-GitHub-Login: sebkur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just got around to trying my changes on a NixOS live CD. I cloned this repository and then ran `nix-build -A briar-desktop`. Afterwards I can run `./result/bin/briar-desktop -v`, however briar-desktop cannot run the Tor executable that we ship with the app. I didn't know about this, but apparently it's not trivial at all to run arbitrary binaries on NixOS! No idea how to move forward with this. @onny if you've got any idea that would be very useful. (Btw. I also tried a new Tor binary we just compiled that does no longer require zstd. However the whole problem of not being able to run the executable seems not to have anything to do with the dependency on zstd).
