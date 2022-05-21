From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsi686Linux.gdb: fix formatting for 32-bit systems
Date: Sat, 21 May 2022 20:23:55 +0000
Message-ID: <173844.c1133763554@nixpkgs.nixlore.dev>
In-Reply-To: <173844@nixpkgs.nixlore.dev>
References: <173844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173844#issuecomment-1133763554
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * We most likely want some fix for 32-bit gdb on `staging-next` already – that's going to 22.05, contrary to current `staging`.
> * Perhaps the fix could be conditional at this very moment, as I don't like delaying the release process.

Sounds good. Retargeted against `staging-next`.

> * Why did you choose for this instead of fixing by the patch when you've written it already?  (I might find some time to review the patch a bit in that case, too.)

I wrote the patch after the formatting hack and was not sure when it gets accepted upstream.

I added the patch to nixpkgs repository and applied it conditionally.
