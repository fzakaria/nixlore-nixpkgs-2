From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen-0_56-kernel: init at 0.56.0
Date: Wed, 24 May 2023 21:49:14 +0000
Message-ID: <233838.c1561971728@nixpkgs.nixlore.dev>
In-Reply-To: <233838@nixpkgs.nixlore.dev>
References: <233838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233838#issuecomment-1561971728
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So far I always went the route of patching the kernel for compatibility with whatever rust-bindgen was available in nixpkgs, and I think I would prefer that here too.
> Usually it's small changes like flags being renamed that break the compatibility

That sounds reasonable, although we'll still have to override bindgen to use a newer Clang.  Do you have an example of one of your kernel patches?
