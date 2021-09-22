From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] super-slicer.stable: 2.3.56.8 -> 2.3.56.9
Date: Wed, 22 Sep 2021 11:45:33 +0000
Message-ID: <136962.r760800649@nixpkgs.nixlore.dev>
In-Reply-To: <136962@nixpkgs.nixlore.dev>
References: <136962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136962#pullrequestreview-760800649
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been thinking about having a seperate 'staging' package. The problem I see with this is that there don't seem to be no real release cycle, i.e. no dedicated staging/preview process. Early versions for a minor version (i.e. 2.3.57.0) seem to be more like an alpha or release candidate in other projects. I.e. after a release is considered stable, releases after that are stable as well for a time.

This would lead to "staging" to potentially be an older versions than "stable". I think I'd be happier with naming it "*-latest" and keeping it always at the latest release.

I'm not sure how other maintainers decide if a separate package for cutting edge releases is appropriate though.
