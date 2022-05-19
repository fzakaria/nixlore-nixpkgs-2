From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/types.nix: listOf.check needs to check the elements
Date: Thu, 19 May 2022 22:31:47 +0000
Message-ID: <173568.c1132267500@nixpkgs.nixlore.dev>
In-Reply-To: <173568@nixpkgs.nixlore.dev>
References: <173568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173568#issuecomment-1132267500
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Btw there's another PR that wanted to do the same, but with a different motivation and an alternate solution: #168295

Thanks for linking to that; that PR is closed and wouldn't pass CI if reopened.  It also makes `checkMeta` on-by-default which is a policy change that I would prefer not get mixed up with the issue I'm addressing here.
