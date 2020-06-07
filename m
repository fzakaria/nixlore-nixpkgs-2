From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sun, 07 Jun 2020 19:25:56 +0000
Message-ID: <89388.c640267288@nixpkgs.nixlore.dev>
In-Reply-To: <89388@nixpkgs.nixlore.dev>
References: <89388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89388#issuecomment-640267288
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what's the frequency of staging-next being merged into master, but it does mean that the mobile nixos jobset will fail for that whole duration.

Not ideal, though I know [being tier 3](https://github.com/NixOS/rfcs/blob/master/rfcs/0046-platform-support-tiers.md#appendix-a-non-normative-description-of-platforms-in-november-2019) it's okay if it fails.

My main concern with accepting regressions in master for cross-compilation is that they sometimes end up hard to bisect. Having multiple staging-next rounds to bisect through is way harder than only one.

(Though for this particular round, the point is likely moot, I'll test with the added fix soon.)
