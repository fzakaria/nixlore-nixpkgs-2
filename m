From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] b2sum: unstable-2018-06-11 -> 20190724
Date: Tue, 08 Nov 2022 15:13:14 +0000
Message-ID: <198456.c1307377547@nixpkgs.nixlore.dev>
In-Reply-To: <198456@nixpkgs.nixlore.dev>
References: <198456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198456#issuecomment-1307377547
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @AndersonTorres there is no real advantage of using finalAttrs over rec.

Well, getting rid of rec is an advantage.

> Overlays completely overwrite src most of the time anyway.

You are merely stating that it is harmless...

> But it is still pretty new, most likely has some weird edge cases and performance bad when nested.

This is a good motivation to battle-test it, not to avoid it.

> I would highly prefer if we don't use it villy nilly in some packages.

I am for using it and report such edge cases. Burying an improvement on the codebase is not a good thing.

> 
> Also from a reviewer perspective it is unnecessary to suggest it here.

You have a point.
