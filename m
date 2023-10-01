From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: minimal documentation of supported platforms
Date: Sun, 01 Oct 2023 07:36:27 +0000
Message-ID: <254741.c1741991347@nixpkgs.nixlore.dev>
In-Reply-To: <254741@nixpkgs.nixlore.dev>
References: <254741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254741#issuecomment-1741991347
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But at least the definitions of the tiers could be copied to an appendix?

@7c6f434c my concern with doing that is: I think that unless the tiers are actually implemented[^1] in practice, there is little point in adding them to the manual, and could even be misleading.

It seems to me that there's at least some (and maybe a lot of) work that would need to be done "behind the scenes" before the tiers can be said to represent something actually existing[^2]. At that point the definitions should definitely be added to the manual.

But that's work I realized I wasn't able to do (see https://github.com/NixOS/nixpkgs/pull/245368), so I'd prefer to keep these two aspects separated.

[^1]: By implemented I mean: followed by platform maintainers, reflected in organizational structure, CI
[^2]: It could also be that I'm wrong, and that the tiers are mostly implemented, which goes to show I'm not the right person to make the call of whether this should be included.
