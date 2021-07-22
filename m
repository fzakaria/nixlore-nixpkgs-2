From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aether: init at 2.0.0-dev.15
Date: Thu, 22 Jul 2021 06:50:59 +0000
Message-ID: <130105.c884692734@nixpkgs.nixlore.dev>
In-Reply-To: <130105@nixpkgs.nixlore.dev>
References: <130105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130105#issuecomment-884692734
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @roberth Seem like a check for some inferior, proprietary OS got stuck. Is there something I can do about it?

The problem is with our tooling. To be honest, I don't know the exact status of the ofborg x86_64-darwin builders, but I'm pretty sure it's not because of the operating system.

You can ignore the darwin commit status because you didn't package for it and `meta.platforms` is correct.

> some inferior, proprietary OS

Please don't make a fool of yourself.

Also, complacency is a real problem for open source if "it" wants to compete in the OS arena. It's not the root cause though and I won't blame any individual for it.

But hey, let's enjoy ourselves :)
