From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [reverted] python2 and python3: reproducible builds
Date: Wed, 30 Dec 2020 14:59:50 +0000
Message-ID: <107965.c752651510@nixpkgs.nixlore.dev>
In-Reply-To: <107965@nixpkgs.nixlore.dev>
References: <107965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107965#issuecomment-752651510
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Non-optimized bytecode is now removed, which I think means `__debug__ = false`.

I don't know which .pyc is actually picked up when bytecode is available for multiple optimization levels.
