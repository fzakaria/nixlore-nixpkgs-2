From: "felipemarins" <felipemarins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentabletdriver: 0.6.1 -> 0.6.2.0
Date: Sun, 02 Jul 2023 22:26:45 +0000
Message-ID: <241089.c1616873935@nixpkgs.nixlore.dev>
In-Reply-To: <241089@nixpkgs.nixlore.dev>
References: <241089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241089#issuecomment-1616873935
X-GitHub-Login: felipemarins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it in a VM with USB redirection enabled for the graphics tablet (a Wacom CTL-472 in my case) because I don't have a NixOS installation right now. But, besides that, it builds and everything seems to be working just fine. I'm new in testing PRs from nixpkgs, but I used the nixpkgs-review tool (which I think may be the right way to do it). Here's what I tested: Basic driver functionality, pressure sensitivity, the OpenTabletDriver GUI, the Tablet Debugger from the GUI, and I also tested it on Krita.
Everything works fine but if you think that I should realize tests outside VM, I may provide that later.
