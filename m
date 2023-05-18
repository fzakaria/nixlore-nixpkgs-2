From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: manual-config: use a non-random path for $buildRoot
Date: Thu, 18 May 2023 14:08:52 +0000
Message-ID: <232508.c1553118259@nixpkgs.nixlore.dev>
In-Reply-To: <232508@nixpkgs.nixlore.dev>
References: <232508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232508#issuecomment-1553118259
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tried it, didn't work, might have done something wrong but I think keeping the build dir deterministic is probably for the best anyway.

I think a random build dir is probably a good thing, because if the kernel does end up including references to its build dir, we want to know about that.  Having it change every time makes it more likely we'll notice.
