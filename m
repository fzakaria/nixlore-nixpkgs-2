From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arm-trusted-firmware: tell Makefile how our C compilers are named
Date: Wed, 09 Aug 2023 12:22:36 +0000
Message-ID: <247922.c1671225953@nixpkgs.nixlore.dev>
In-Reply-To: <247922@nixpkgs.nixlore.dev>
References: <247922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247922#issuecomment-1671225953
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lopsided98 Thanks, you are right! Got confused by precisely that trick. I added an explanatory comment and removed `CC_FOR_BUILD` from the environment of that derivation (just to be safe) in a new commit.
