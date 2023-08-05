From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pysigma: 0.10.4 -> 0.10.5
Date: Sat, 05 Aug 2023 03:36:07 +0000
Message-ID: <247217.c1666373773@nixpkgs.nixlore.dev>
In-Reply-To: <247217@nixpkgs.nixlore.dev>
References: <247217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247217#issuecomment-1666373773
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a couple of projects that depend on this one that have pinned their dependency on pysigma 0.9. This part of the release notes also sounds a little scary:

- The order of ProcessingPipeline parameters has changed. New elements postprocessing_items and finalizers were added between items and vars.
- The order of ProcessingItem parameters has changed. The identifier is now located after rule_conditions and before detection item and field name conditions.

Although from the couple of projects that depend on this I sampled, they all are using named keyword arguments and are unaffected.
