From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Write meta attribute as JSON into the derivation
Date: Wed, 20 Sep 2023 15:17:25 +0000
Message-ID: <256296.c1727935545@nixpkgs.nixlore.dev>
In-Reply-To: <256296@nixpkgs.nixlore.dev>
References: <256296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256296#issuecomment-1727935545
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or maybe even keep it in "source" derivations and not in "package" derivations.

Given the package drv, we can almost always identify the src, unpack it, and scan the result for licenses. No new drv needed, probably gets you 95% coverage with a simple script. Seems like a perfect fit for @domenkozar's "make it work" stage.
