From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Sun, 14 Jan 2024 23:43:32 +0000
Message-ID: <190129.c1891113979@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#issuecomment-1891113979
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm quite happy with the state of this now, so if anyone has any more feedback I'd love to hear it.

It how has no changes to other packages, even on darwin.  

I have fixes for all the TODOs (except the update script) ready to go, but they all trigger rebuilds of the existing SDKs, so I want to keep them separate.

@SuperSandro2000 I addressed all your suggestions, except for the ones about line wrapping.  I'd like to know how you arrived at those, so I can configure my editor accordingly.

@JamieMagee @raphaelr I still haven't encountered the problem you were having building in nixpkgs-review.  I have since fixed one possibly non-deterministic build failure in stage0, but it's not consistent with the logs you sent.  If you can still reproduce it, I would appreciate some help diagnosing it (https://github.com/NixOS/nixpkgs/pull/190129#issuecomment-1881964954).  @GGG-KILLER did a successful review build since then.

I haven't been able to test on x86_64-darwin, because emulation was too slow to do it in a reasonable amount of time.  If anyone is able to help test that, I'd appreciate it, but I don't think we should hold this up based on it.
