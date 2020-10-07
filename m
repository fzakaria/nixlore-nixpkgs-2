From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/darwin: put compiler-rt into bootstrap tarball
Date: Wed, 07 Oct 2020 16:38:47 +0000
Message-ID: <94426.r504069298@nixpkgs.nixlore.dev>
In-Reply-To: <94426@nixpkgs.nixlore.dev>
References: <94426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94426#pullrequestreview-504069298
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I mentioned this before on irc, but I think this is more of a bootstrapping issue. Keeping as much as possible out of the bootstrap tarball makes bootstrapping more flexible and simplifies introducing a new architecture.

All that said I don't see a particularly big problem with adding compiler-rt.

Reviewed-by: LnL7 <LnL7@users.noreply.github.com>
