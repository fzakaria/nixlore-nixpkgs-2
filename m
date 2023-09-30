From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc9{6,8}: work around output cycles on aarch64-darwin
Date: Sat, 30 Sep 2023 21:40:06 +0000
Message-ID: <258280.c1741865081@nixpkgs.nixlore.dev>
In-Reply-To: <258280@nixpkgs.nixlore.dev>
References: <258280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258280#issuecomment-1741865081
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's see if ofborg is able to build this for us to test:

@ofborg build haskell.packages.ghc963.ormolu

(_edit_: this appears to fail on aarch64-darwin, but it looks just like an expected timeout? Likely not related to the patch added in this PR.)
