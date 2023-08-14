From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.customisation.makeScope: Make `overrideScope` consistent with `makeScopeWithSplicing`
Date: Mon, 14 Aug 2023 03:38:40 +0000
Message-ID: <248988.r1576013928@nixpkgs.nixlore.dev>
In-Reply-To: <248988@nixpkgs.nixlore.dev>
References: <248988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248988#pullrequestreview-1576013928
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Oof, the fact that `overrideScope'` didn't even exist on `makeScopeWithSplicing` is pretty bad, because depending on the set, only one of `overrideScope` or `overrideScope'` would work, and the other would warn or error, without a safe choice that always worked.

I'm generally okay with this change though
