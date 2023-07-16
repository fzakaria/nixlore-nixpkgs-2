From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: strip debug symbols from libgcc output
Date: Sun, 16 Jul 2023 21:30:49 +0000
Message-ID: <243771.c1637194450@nixpkgs.nixlore.dev>
In-Reply-To: <243771@nixpkgs.nixlore.dev>
References: <243771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243771#issuecomment-1637194450
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However I'm not sure how to test that this doesn't break anything.

Try building `tests.cross.sanity`.  Make sure you have a lot of builders.

Considering how much trouble `libgcc` gives us I'm a bit uneasy about this being enabled in the Hydra builds unless `separateDebugInfo` is used.  I'm not really up to speed yet on how we deal with debug symbols, but I'll start figuring it out.
