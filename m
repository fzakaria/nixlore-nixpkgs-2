From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc9{6,8}: work around output cycles on aarch64-darwin
Date: Sun, 01 Oct 2023 15:06:46 +0000
Message-ID: <258280.c1742109707@nixpkgs.nixlore.dev>
In-Reply-To: <258280@nixpkgs.nixlore.dev>
References: <258280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258280#issuecomment-1742109707
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like `ormolu` is not failing anymore on the M1 runner. The build has now run [into a different issue](https://gitlab.haskell.org/ghc/ghc/-/issues/24041) which is unrelated to this change.
