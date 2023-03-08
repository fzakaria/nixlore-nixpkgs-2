From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: fix build on ARMv6
Date: Wed, 08 Mar 2023 18:46:14 +0000
Message-ID: <205176.c1460690318@nixpkgs.nixlore.dev>
In-Reply-To: <205176@nixpkgs.nixlore.dev>
References: <205176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205176#issuecomment-1460690318
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This was already possible before, with `{ system = "armv6l-linux"; gcc.arch = "armv6k"; }`, but if you say it makes sense to treat as a separate architecture, that's fine with me.

It seems that change is only needed if you want to use a target triple like `armv6k-unknown-linux-gnueabihf`. I think I tried this at one point, but I don't remember if it broke something or there was just no real benefit to using it.
