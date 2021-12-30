From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Packaged extra JAX libs
Date: Thu, 30 Dec 2021 22:24:08 +0000
Message-ID: <152754.c1003199709@nixpkgs.nixlore.dev>
In-Reply-To: <152754@nixpkgs.nixlore.dev>
References: <152754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152754#issuecomment-1003199709
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh very nice! I myself packaged a few of these on my fork of nixpkgs (https://github.com/samuela/nixpkgs/tree/scratch) but never got around to contributing them upstream. 

I think these changes all look good to me broadly speaking. However, my preference is to keep PRs as small as possible. Would you mind sending PRs for each package independently? I know that is a bit more work on your part, but I promise to review and merge them as quickly as possible to keep the process moving along smoothly for you.

> @samuela I took the liberty of switching `dm-tree` to source builds in place (the `master` version now builds with `cmake` => no need to keep around binary version?) and keeping you in maintainers in the resulting package - I hope that's fine :-)

Yes, I think that's great!
