From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arm-trusted-firmware: tell Makefile how our C compilers are named
Date: Sat, 19 Aug 2023 21:28:13 +0000
Message-ID: <247922.c1685115456@nixpkgs.nixlore.dev>
In-Reply-To: <247922@nixpkgs.nixlore.dev>
References: <247922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247922#issuecomment-1685115456
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> overriding the binutils version used to build something is a bit finnicky.

I've always wondered why that is so difficult.  Is there some fundamental reason why that is the case?

Being able to `overrideBinutils` the same way we can `overrideCC` is a need that I encounter quite frequently.  I know @RaitoBezarius has a pressing need for it.
