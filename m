From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Agda: Fix haskell version 2.6.1
Date: Fri, 12 Jun 2020 08:36:15 +0000
Message-ID: <90143.c643149398@nixpkgs.nixlore.dev>
In-Reply-To: <90143@nixpkgs.nixlore.dev>
References: <90143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90143#issuecomment-643149398
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cabal2nix cabal://Agda` also has `hydraPlatforms = stdenv.lib.platforms.none;` so I expect this is set somewhere in nixpkgs. I'll have a look
