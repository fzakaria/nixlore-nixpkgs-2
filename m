From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-language-server hangs on some systems, but not on others
Date: Wed, 03 Aug 2022 16:34:03 +0000
Message-ID: <145791.c1204202843@nixpkgs.nixlore.dev>
In-Reply-To: <145791@nixpkgs.nixlore.dev>
References: <145791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145791#issuecomment-1204202843
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried building using stack(1), but it complains that no binary distribution found for my (libc, curses) version. I tried to rebuild on my hls on my box from Nix sources (substitute = false) with no avail.

Have you tried with just cabal? Also you might have ABI issues, this script might help you determine if so:

https://github.com/NixOS/nixpkgs/issues/175565
