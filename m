From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: Use default cabal verbosity
Date: Wed, 22 Sep 2021 14:33:49 +0000
Message-ID: <138829.c924990387@nixpkgs.nixlore.dev>
In-Reply-To: <138829@nixpkgs.nixlore.dev>
References: <138829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138829#issuecomment-924990387
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback! I agree that @maralorn gives good rationale for keeping the extra verbosity.

Creating a configuration option isn't a bad idea, but I myself probably wouldn't use it --- I prefer to use upstream defaults whenever possible. (That's part of the reason I opened this PR in the first place, I guess.) Maybe someone else will add it. :)
