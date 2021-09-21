From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: Use default cabal verbosity
Date: Tue, 21 Sep 2021 23:52:35 +0000
Message-ID: <138829.c924470331@nixpkgs.nixlore.dev>
In-Reply-To: <138829@nixpkgs.nixlore.dev>
References: <138829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138829#issuecomment-924470331
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @maralorn's comment.

But what we could do is put `--verbose` behind a configuration option, so it would make it easier for users to turn off verbosity.
