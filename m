From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deno no longer working on darwin due to tinycc being broken
Date: Mon, 18 Jul 2022 17:23:22 +0000
Message-ID: <181982.c1187842189@nixpkgs.nixlore.dev>
In-Reply-To: <181982@nixpkgs.nixlore.dev>
References: <181982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181982#issuecomment-1187842189
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for raising this. I shouldn't have missed this.

I'll try fix tinycc and if we can't Mac might be able to fall back to the same non-tinycc method (even if it has some performance penalties) until they migrate to asm
