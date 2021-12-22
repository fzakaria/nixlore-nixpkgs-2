From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghcjs: Don't use upstream `config.sub`
Date: Wed, 22 Dec 2021 05:27:44 +0000
Message-ID: <151689.c999297946@nixpkgs.nixlore.dev>
In-Reply-To: <151689@nixpkgs.nixlore.dev>
References: <151689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151689#issuecomment-999297946
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this requires one additional change to fix the GHCJS build on `aarch64-darwin` which I haven't submitted, yet (which is to disable tests for `haskell.packages.ghc8107.happy_1_19_12`).  I'm still seeing if the test suite for that can be fixed instead of disabled

However, if you disable the `happy-1.19.12` test suite then this change fixes the `ghcjs` build on `aarch64-darwin`
