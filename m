From: "frobware" <frobware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: {28,29.1-rc1} -> 29.1
Date: Mon, 31 Jul 2023 14:45:40 +0000
Message-ID: <246203.c1658518829@nixpkgs.nixlore.dev>
In-Reply-To: <246203@nixpkgs.nixlore.dev>
References: <246203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246203#issuecomment-1658518829
X-GitHub-Login: frobware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > How to fix the miscompilations on Darwin?
> 
> Afaik this only happens on aarch64-darwin? I think we should disable native compilation for aarch64-darwin for the time being.
> 
> This should "only" result in a performance regression for users, not a functional regression.

Do we know if this was failing on Darwin for 29.1-rc1?
