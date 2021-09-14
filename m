From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp_4: init at 4.0.1
Date: Tue, 14 Sep 2021 16:24:48 +0000
Message-ID: <137707.c919310917@nixpkgs.nixlore.dev>
In-Reply-To: <137707@nixpkgs.nixlore.dev>
References: <137707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137707#issuecomment-919310917
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Random question: in all-packages.nix there is a hack to get it building on i686. Is anyone using arrow-cpp on i686 these days? Could we just drop support for that?

I do, however not with recent nixpkgs, so I don't mind if we drop the support.

@GrahamcOfBorg build pkgsi686Linux.arrow-cpp
