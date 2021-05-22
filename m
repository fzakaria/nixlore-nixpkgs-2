From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installation Iso dropping into grub prompt on boot
Date: Sat, 22 May 2021 20:13:04 +0000
Message-ID: <123376.c846457998@nixpkgs.nixlore.dev>
In-Reply-To: <123376@nixpkgs.nixlore.dev>
References: <123376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123376#issuecomment-846457998
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if there's also a combination knock-on effects of failure states not being handled the same way.

I don't have any *failure-inducing* hardware to test with, but my gut feeling tells me that on GRUB 2.04 failures would be much softer and things *tried* to continue, while on 2.06 it looks like (hard to tell!) that it might not really try.
