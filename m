From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: tabby
Date: Sun, 14 Jan 2024 18:31:18 +0000
Message-ID: <233509.c1891032529@nixpkgs.nixlore.dev>
In-Reply-To: <233509@nixpkgs.nixlore.dev>
References: <233509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233509#issuecomment-1891032529
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think my next move would be try to repro this in offline mode outside of Nix, since if it doesn't build in offline mode at all then we've got bigger problems; additionally I would also try to generate a new lockfile that hopefully makes things build
