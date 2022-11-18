From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-web: convert to buildNpmPackage
Date: Fri, 18 Nov 2022 16:12:41 +0000
Message-ID: <200475.c1320232431@nixpkgs.nixlore.dev>
In-Reply-To: <200475@nixpkgs.nixlore.dev>
References: <200475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200475#issuecomment-1320232431
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was talking about packages inside nixpkgs. I think all of them can have their own `node-deps.nix`, and we could forgo the global `node-packages.nix`? (This is complete speculation)

Some people are annoyed and find problematic that nixpkgs is holding so much data due to lockfiles appearing from everywhere in the repository, I am sympathetic to the issue, even if I am not really affected as I have plenty of disk space and fiber-speed bandwidth more or less everywhere.

Maybe, there should be a discussion on (a) what is the objective of lockfile reduction in nixpkgs? (b) how to balance this out with our objective of observability/SBOMs/supply chain security/transparency/auditability/etc. ?
