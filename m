From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pynitrokey: add missing python dependency
Date: Wed, 13 Sep 2023 12:01:15 +0000
Message-ID: <254903.r1624368847@nixpkgs.nixlore.dev>
In-Reply-To: <254903@nixpkgs.nixlore.dev>
References: <254903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254903#pullrequestreview-1624368847
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I reproduced the import error with `nitropy nk3 list` (doesn't need NK hardware) and that this PR fixes it.

Result of `nixpkgs-review pr 254903` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- pynitrokey
- pynitrokey.dist

Reviewed-by: panicgh <panicgh@users.noreply.github.com>
