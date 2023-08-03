From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes for pkgsLLVM with llvmPackages_{15,16,git}
Date: Thu, 03 Aug 2023 12:12:51 +0000
Message-ID: <246577.c1663871427@nixpkgs.nixlore.dev>
In-Reply-To: <246577@nixpkgs.nixlore.dev>
References: <246577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246577#issuecomment-1663871427
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’d have expected that to have been fixed by #241178 and #242060. I do sometimes test Linux, but I don’t check pkgsLLVM. Fixing things on Darwin is already a fair bit of work. sweat_smile

Ah cool. I may take a moment to see if I can understand why those fixes aren't working in my case.

> I’ve spent the last few months trying to proactively address these before #241692 is merged. 

Phew, sounds like a lot of work-- thanks for your contributions there!

> That does sound like a bug. I guess this has “worked” in the past because no one has actually tried linking against whichever compiler-rt runtime is using assert on a no-libc build.

You mean a compiler-rt bug?
