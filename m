From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3: fix overriding of interpreters, closes #163639
Date: Thu, 21 Apr 2022 06:23:32 +0000
Message-ID: <169475.c1104762388@nixpkgs.nixlore.dev>
In-Reply-To: <169475@nixpkgs.nixlore.dev>
References: <169475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169475#issuecomment-1104762388
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I pushed a commit fixing the cross issue in [adisbladis@b4fbe2e](https://github.com/adisbladis/nixpkgs/commit/b4fbe2eba220b4f0184cb69c8b0de7cc79627948)
> I'm not a huge fan of the solution as it's a bit crude and adds maintenance burden (any function options would have to be kept in sync with the `inputs` attrset), but it's the only thing I could come up with.

That makes sense. I suppose we could filter derivations out of `inputs`.
