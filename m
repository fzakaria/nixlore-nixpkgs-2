From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] kernel/manual-config: prevent chmod errors when there is no arch specific Makefile
Date: Thu, 31 Dec 2020 10:15:25 +0000
Message-ID: <107525.c752914315@nixpkgs.nixlore.dev>
In-Reply-To: <107525@nixpkgs.nixlore.dev>
References: <107525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107525#issuecomment-752914315
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please provide a commit message that explains the issue and the fix. I had to read the corresponding issue to understand why this change is needed, this should be clear from the commit message.

I made the commit message more elaborate. This issue with `chmod` pops up every now and then in nixpkgs code.. Maybe we should actually patch `chmod` in nixpkgs to behave differently (totally out of the scope of this pr though).
