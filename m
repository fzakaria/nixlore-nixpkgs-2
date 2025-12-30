From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] `__structuredAttrs` TODOs and FIXMEs
Date: Tue, 30 Dec 2025 21:51:10 +0000
Message-ID: <205690.c3700634699@nixpkgs.nixlore.dev>
In-Reply-To: <205690@nixpkgs.nixlore.dev>
References: <205690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-3700634699
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately there are probably still many things to clean up even with my PRs and hacks.

There's a large number of `passAsFile` and `substituteAll` related problems, many of which would cause a large number of rebuilds and are a pain to test, so I only touched the ones that were needed for my own rebuilds so far.
Fixing the rest is something I'd like to do in theory, but I'd like there to be at least consensus on how to consistently change them all so I can be fairly confident PRs would be accepted without major rewrites.

I got very close to rebuilding my complete desktop system, but electron has been banished from my closure some time ago, so I did not hit his particular error.

Can you post the relevant error from the clang build? Might be broken linker flags (e.g. escaped whitespace) or something to do with a wrapper?
