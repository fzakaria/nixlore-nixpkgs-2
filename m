From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] connman: 1.41 -> 1.42
Date: Sun, 20 Aug 2023 09:04:04 +0000
Message-ID: <250222.c1685230902@nixpkgs.nixlore.dev>
In-Reply-To: <250222@nixpkgs.nixlore.dev>
References: <250222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250222#issuecomment-1685230902
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bump version, use finalAttrs idiom instead of rec, remove patches that are part of the release, and use SRI hashes
>
> Also replaced maintainer with myself as it seems they are part of the retired contributors group

This sounds like the 1 commit should be split into 3:
* bump
* use finalAttrs pattern
* update maintainers
