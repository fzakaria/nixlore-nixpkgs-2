From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarfs: 0.6.1 -> 0.6.2
Date: Mon, 24 Oct 2022 20:08:13 +0000
Message-ID: <197592.c1289542994@nixpkgs.nixlore.dev>
In-Reply-To: <197592@nixpkgs.nixlore.dev>
References: <197592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197592#issuecomment-1289542994
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be partially our fault: https://github.com/NixOS/nixpkgs/blob/ab8e65a6de403ef1bcd08c04fe27a043820f2eec/pkgs/development/libraries/cxxopts/default.nix#L21

I don't know why that setting doesn't happen or if there's a better way for Folly to check the architecture. There is a comment that CMAKE_LIBRARY_ARCHITECTURE might not be set so clearly they've seen this before but as a consequence defaulting to x86_64 seems weird. I'm not clued into CMake much.
