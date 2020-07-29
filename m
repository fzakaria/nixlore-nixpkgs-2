From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss: enable libpkix build
Date: Wed, 29 Jul 2020 19:51:21 +0000
Message-ID: <94188.c665868303@nixpkgs.nixlore.dev>
In-Reply-To: <94188@nixpkgs.nixlore.dev>
References: <94188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94188#issuecomment-665868303
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh scratch my last comment! I forgot that `cacert` only uses `nss.src` directly, so this PR won't rebuild that.

Today I learned. That's cool, then we can probably just go with this.

Could use some more testers from #93955, maybe.
