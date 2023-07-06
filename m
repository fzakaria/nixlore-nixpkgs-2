From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: fetch submodules in parallel
Date: Thu, 06 Jul 2023 16:51:40 +0000
Message-ID: <238733.c1624000075@nixpkgs.nixlore.dev>
In-Reply-To: <238733@nixpkgs.nixlore.dev>
References: <238733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238733#issuecomment-1624000075
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't we backport this to 23.05? It's not as much a breaking change as it seems. And we do have [fodwatch](https://tapesoftware.net/fodwatch/) monitoring FODs now.

It's still a possible breaking change at all for downstream users

> Or the worst case scenario would be us reverting this PR and making the new implementation an opt-in, which suffers the poor discoverability as fetchpatch2 does.

I think it's fine to leave as-is. The behavior is probably more correct now, so I don't think we should revert (especially if we revert to make it a poorly discoverable opt-in)
