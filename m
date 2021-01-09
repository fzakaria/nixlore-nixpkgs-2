From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME fails with JWS verification error
Date: Sat, 09 Jan 2021 16:27:29 +0000
Message-ID: <101445.c757330797@nixpkgs.nixlore.dev>
In-Reply-To: <101445@nixpkgs.nixlore.dev>
References: <101445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101445#issuecomment-757330797
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In case it helps investigate, as shown I had 2 accounts in there: 69ee2edeb33d810e73af and a08753dac6798f4adeab. However, they had the same config, except from different /acct IDs

This makes sense if you have just applied the backported changes, since it changed the way the accountID hash is generated.

As for why you got JWS verification error, it still doesn't make sense to me. Have you got multiple certs configured with the same account on either host? At this point, I feel the best investment of my time is to go to upstream on this issue and ask them about it, but it's difficult when I cannot reproduce this in any of my own setups.
