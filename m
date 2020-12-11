From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME Combination of rate limit and "account not registered"
Date: Fri, 11 Dec 2020 23:07:42 +0000
Message-ID: <106565.c743472376@nixpkgs.nixlore.dev>
In-Reply-To: <106565@nixpkgs.nixlore.dev>
References: <106565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106565#issuecomment-743472376
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Yeah the account limit (of 5) persists for 24 hours or a week, I can't remember which right now.
> 
> 3 hours, so not the biggest issue :)
> 
> @m1cr0man Now I understand what's going wrong! Maybe you want a `.target` for the account creation, separate from the cert generation?

Ah yes that's a lot less time 😅 . Hm and the .target is a good suggestion. I suppose it could be done. This was suggested in the past, and my problem with it was figuring out what cert to use for account creation (you can't _just_ create an account with lego, has to be done as part of cert retrieval). I could just take the first cert associated for each account. Yeah I'll try doing that this weekend :)
