From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qdmr: fix eval with aliases disabled
Date: Mon, 13 Feb 2023 18:07:43 +0000
Message-ID: <216196.c1428420315@nixpkgs.nixlore.dev>
In-Reply-To: <216196@nixpkgs.nixlore.dev>
References: <216196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216196#issuecomment-1428420315
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Going to test the pr with hardware later today or tomorrow ^^

This shouldn't actually change the package at all — it's the same input, just being referred to with a different name.  (Although it will cause a rebuild, since I changed the order of the inputs to maintain alphabetical ordering.)

And we don't really have a couple of days to wait here, unfortunately.  If a package doesn't evaluate at all, it blocks the nixos-unstable channel from updating entirely, so no updates can go through until it's fixed.  So this needs to be merged pretty much right away.
