From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] insync: 3.3.5.40925 -> 3.8.5.50499
Date: Sat, 06 May 2023 21:26:28 +0000
Message-ID: <205954.c1537226139@nixpkgs.nixlore.dev>
In-Reply-To: <205954@nixpkgs.nixlore.dev>
References: <205954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205954#issuecomment-1537226139
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, actually it may be a good time to ask everyone in this thread a question, considering where we are:

1. Upstream insync-v3 does not seem to move on from python37 anytime soon.
2. As a result, packaging is quite a challenge since all python37 dependencies must be rebuilt for this package, especially pyside for Qt.
3. Currently only on 22.11 this package can still be built, though some fundamental issue still persists re notification try icon.

Instead of giving up and abandoning this package, I have a proposal, how about we change it to using steam-run as runner instead? Downside is that whoever needs this package is damned to have the entire steam-run dependency; but upside is it becomes much easier to package.

I will give two vote options, please signal your preference:

1. :+1: yes steam-run
2. :-1:  noooooo
