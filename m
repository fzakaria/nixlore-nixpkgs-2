From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't create basic electron app, either using node2js, npm or yarn. Error spawn ENOENT
Date: Sun, 03 Mar 2024 04:25:17 +0000
Message-ID: <167495.c1975017073@nixpkgs.nixlore.dev>
In-Reply-To: <167495@nixpkgs.nixlore.dev>
References: <167495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167495#issuecomment-1975017073
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the same `getaddrinfo ENOTFOUND github.com` error in my `buildNpmPackage`-based expression, and setting `ELECTRON_SKIP_BINARY_DOWNLOAD=1` ([example](https://github.com/NixOS/nixpkgs/blob/268690ff59e25a06a7c782900144df92ed545584/pkgs/applications/audio/pocket-casts/default.nix#L23)) allows the build to proceed.
