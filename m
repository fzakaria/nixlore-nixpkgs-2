From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Coredns add plugins
Date: Sun, 11 Dec 2022 17:46:51 +0000
Message-ID: <205649.c1345615169@nixpkgs.nixlore.dev>
In-Reply-To: <205649@nixpkgs.nixlore.dev>
References: <205649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205649#issuecomment-1345615169
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. This should show the use of pinned plugin versions to ensure reproducibility.

I don't quite understand. Do you want to see plugins being able to be pinned? If so, then yeah, that would be good. I'll think of ways how to do that.

> 2. Additionally, to improve UX, you should introduce FOD hash validation by checking the `go.sum` files.

I'm afraid I'm not confident enough in my Go package management to understand how that would be done. That would be really great to have, though!


> All in all, I'm not really sure how I feel about this. I think it _could_ work, but ideally we'd do something like I did in [#14671 (comment)](https://github.com/NixOS/nixpkgs/issues/14671#issuecomment-1253111596), but that has its own issues.

I think you solution looks cleaner, yeah. I think implementing it is harder, and once again, I'm not quite confident enough in my Go package management. We'd also have to write update scripts for CoreDNS plugins if we hope to have that usable, which I've never done and I'm not sure how easy it is. With some help I'm thinking we'll manage to implement it nicely.

> _wishes for WebAssembly plugins to avoid all of this pain_

Oh yeah, there is a lot of pain.
