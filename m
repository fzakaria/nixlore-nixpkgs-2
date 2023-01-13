From: "dev-null-undefined" <dev-null-undefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imhex: 1.19.3 -> 1.24.3
Date: Fri, 13 Jan 2023 23:54:04 +0000
Message-ID: <197762.c1382591844@nixpkgs.nixlore.dev>
In-Reply-To: <197762@nixpkgs.nixlore.dev>
References: <197762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197762#issuecomment-1382591844
X-GitHub-Login: dev-null-undefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@panicgh can you bump the version to 1.26.2
I have created a commit trying to do that, but I don't want to steal the PR from you https://github.com/dev-null-undefined/nixpkgs/commit/bb9355b2a2d7b57d45390e4e10737118444b8bf2
Had to move some of the steps to `postBuild` phase otherwise the CMake install phase would try to create them in install phase resulting into fail with error `permission denied` on trying to create those directories.
Many thanks to @x10an14 for debugging that with me and helping me out.
