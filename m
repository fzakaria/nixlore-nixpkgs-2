From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc9{6,8}: work around output cycles on aarch64-darwin
Date: Sun, 01 Oct 2023 09:51:15 +0000
Message-ID: <258280.c1742026125@nixpkgs.nixlore.dev>
In-Reply-To: <258280@nixpkgs.nixlore.dev>
References: <258280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258280#issuecomment-1742026125
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout looks like it failed because `ghc963` is missing on this branch. Can you trigger a build on `ghc962`?
