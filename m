From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311.pkgs.asynctest: disable
Date: Mon, 13 Feb 2023 19:17:37 +0000
Message-ID: <216168.c1428516908@nixpkgs.nixlore.dev>
In-Reply-To: <216168@nixpkgs.nixlore.dev>
References: <216168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216168#issuecomment-1428516908
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Currently approx. 40 modules are still using `asynctest`.
> 
> Yeah, that's my motivation here. Disabling it will save time figuring out why those packages are broken.

Not all of them are broken though, e.g. because some actually don't use asynctest anymore.
Let's try to fix as many as possible and then merge this.
