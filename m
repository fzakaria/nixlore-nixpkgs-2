From: "eliasnaur" <eliasnaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: delete the NIX_COREFOUNDATION_RPATH sledgehammer
Date: Sat, 06 May 2023 15:37:04 +0000
Message-ID: <226048.c1537166937@nixpkgs.nixlore.dev>
In-Reply-To: <226048@nixpkgs.nixlore.dev>
References: <226048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226048#issuecomment-1537166937
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, I could've restarted the failures, but your push makes _everything_ rebuild from scratch (even successes).

Yes, I see that now. Sorry for exposing you to my learning curve.

> Due to the PR veprbl linked I'm unsure whether we would actually see failures from this change. I think it might just link to system frameworks impurely?

For some reason I didn't see this comment before, or I didn't understand its implications. Indeed, it does seem that @veprbl's https://github.com/NixOS/nixpkgs/pull/111385 is a better PR. I shall close this for now and push forward in that PR.
