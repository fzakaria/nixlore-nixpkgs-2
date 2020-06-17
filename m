From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [haskell-updates] Fix reflex, reflex-dom and dependencies.
Date: Wed, 17 Jun 2020 08:03:11 +0000
Message-ID: <90260.c645220392@nixpkgs.nixlore.dev>
In-Reply-To: <90260@nixpkgs.nixlore.dev>
References: <90260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90260#issuecomment-645220392
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`reflex-dom-core` is considered broken, because it has a dependency on the non-existent Haskell package `chrome-test-utils`. Note the explicit `null` assignment that's generated at the end of the expression.
