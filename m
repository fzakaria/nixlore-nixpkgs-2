From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux 5.4.114 breaks HDMI output on Raspberry Pi 3
Date: Mon, 10 May 2021 18:39:43 +0000
Message-ID: <121612.c837120038@nixpkgs.nixlore.dev>
In-Reply-To: <121612@nixpkgs.nixlore.dev>
References: <121612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121612#issuecomment-837120038
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which hardware variant? 3B or 3B+?

I see you traced it to (potentially) being an update between  5.4.111 and  5.4.114  on mainline.

Does it work better with the new LTS (5.10), or with the latest kernel (5.12 today)? Looks like 5.4.117 has been released, any changes? (Not yet updated in Nixpkgs AFAICT)

There may not be much we can do other than say "it's an upstream issue" or "it's hardware specific".

Though I'll be noting that we previously had people with *really hard to trace* issues with HDMI and Raspberry Pi 3B or 3B+, that ended up being specific to their setup. Even though it was a good working  setup, at some point it stopped working well and they had to change the HDMI cable. Unknown why. So it might also be a "YMMV" depending on the exact setup...
