From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc924Binary: remove unnecessary hadrian workaround
Date: Sun, 22 Jan 2023 23:04:42 +0000
Message-ID: <212099.c1399633873@nixpkgs.nixlore.dev>
In-Reply-To: <212099@nixpkgs.nixlore.dev>
References: <212099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212099#issuecomment-1399633873
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `pretty-simple` isn't able to be built, but at least everything up to it is:
https://github.com/NixOS/nixpkgs/pull/212099/checks?check_run_id=10809839330

But the same thing currently happens on `haskell-updates` at least.  So this PR LGTM!
