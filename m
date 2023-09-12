From: "samhug" <samhug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] NixOS `networking.nat`: only port-forward traffic destined for externalIP
Date: Tue, 12 Sep 2023 01:28:10 +0000
Message-ID: <254025.c1714830371@nixpkgs.nixlore.dev>
In-Reply-To: <254025@nixpkgs.nixlore.dev>
References: <254025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254025#issuecomment-1714830371
X-GitHub-Login: samhug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm quite new here, so I'm not sure how to wager a change in semantics vs. making it more intuitive, but I can implement any approach you think is better.

I do think that what you're suggesting is more intuitive then how it works right now.

My thinking with that approach was that it avoids changing the behavior for existing users. After this change anyone who currently specifies `networking.nat.externalIP` will no longer have their ports forwarded from any other external IPs.
I don't know how likely it is that someone is relying on that. I just wanted to call it out so we're aware.

> So let me know if I should be fixing IPv6 in the current approach, or implement `externalDestinationIP`.

I don't actually have merge permissions here so don't let my reviews block you :smile: 
I appreciate your efforts to improve things!
