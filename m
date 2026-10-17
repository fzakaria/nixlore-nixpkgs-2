From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] `__structuredAttrs` TODOs and FIXMEs
Date: Sat, 17 Oct 2026 02:06:07 +0000
Message-ID: <205690.c6228297233@nixpkgs.nixlore.dev>
In-Reply-To: <205690@nixpkgs.nixlore.dev>
References: <205690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-6228297233
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been been working my way through a small number of mostly trivial staging-sized rebuilds over the last few days on my way to make `buildRustPackage` `__structuredAttrs`-by-default reviewable.
My PRs linked above in addition to https://github.com/NixOS/nixpkgs/pull/575037 get the rebuild count down to ~4200 (from ~25000), which isn't too far away from the amount of rust packages we have. I plan on opening a PR for `buildRustPackage` soon, building and fixing newly broken packages there.
