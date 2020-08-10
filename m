From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-sexp: Unmark sexp-grammar as broken
Date: Mon, 10 Aug 2020 11:00:51 +0000
Message-ID: <95067.c671290210@nixpkgs.nixlore.dev>
In-Reply-To: <95067@nixpkgs.nixlore.dev>
References: <95067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95067#issuecomment-671290210
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Munksgaard It looks like `sexp-grammar` depends on `invertible-grammar`, so you'll have to mark that as non-broken as well.

Also, I'd suggest changing the commit message to start with `haskellPackages.sexp-grammar:` instead of `haskell-sexp`.
