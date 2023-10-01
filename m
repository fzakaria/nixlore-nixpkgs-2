From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.rapidfuzz: make numpy optional
Date: Sun, 01 Oct 2023 06:55:43 +0000
Message-ID: <258152.c1741982456@nixpkgs.nixlore.dev>
In-Reply-To: <258152@nixpkgs.nixlore.dev>
References: <258152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258152#issuecomment-1741982456
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Btw. once ofborg is finished evaluating, you can run nix-review without having to do the evaluation locally as it will use the textfile produced by ofborg. This should fix the memory issues.

Wow this is magical! Thank you! But I still couldn't finish running it on my weak laptop because it's a moderately large rebuild (80+ derivations & ~15GiB unpacked dependencies)... I have set up a [github action](https://github.com/bryango/nixpkgs-review-action) for that and let's see how it goes. Thanks!

**Update:** hey it worked! After running on github actions for 1h 20min.
