From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add build target support
Date: Sun, 25 Apr 2021 07:36:28 +0000
Message-ID: <120249.c826274866@nixpkgs.nixlore.dev>
In-Reply-To: <120249@nixpkgs.nixlore.dev>
References: <120249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120249#issuecomment-826274866
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased this on the current `haskell-updates` branch.

Originally, ofborg had run this against a branch that did not evaluate.  This PR should now evaluate, so hopefully ofborg will update this with how many changes this will cause.  Above, Fresheyeball was careful to write this in a way that should cause no changes.

@GrahamcOfBorg build tests.haskell-setBuildTarget
