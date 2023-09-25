From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openssl_3_1: init at 3.1.3
Date: Mon, 25 Sep 2023 10:41:51 +0000
Message-ID: <244893.c1733412116@nixpkgs.nixlore.dev>
In-Reply-To: <244893@nixpkgs.nixlore.dev>
References: <244893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244893#issuecomment-1733412116
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > We could keep a non-default 3.0 as well, that's rather cheap and perhaps someone will find it useful.
> 
> I would rather not unless somebody specifically asks for it and has a good reason for it.

> > This was also discussed on PR #221206
> 
> You've already linked it, but to quote myself "I intend to keep OpenSSL on LTS releases".
> 
> Obviously, I'm not even listed as a maintainer, so I don't really have any say in this and I won't try to block you, but that's what I suggest anyone to do that feels like maintaining openssl in nixpkgs.
> 
> When I tried bumping to 3.1.x in #221206, I couldn't even manage to build up to systemd.

@alyssais Going back to what was discussed here, are you okay with this reason for having a non-default 3.1 ?

I believe we ought to retry in the future to bump to default 3.1 and see at what time do we switch to a strategy where we pin stuff to 3.0.

But IMHO, this should not block this PR any further, I am inclined to merge and move the discussion on defaulting to 3.1 somewhere else while taking into account @ajs124 position.

We have the chance to have multiple OpenSSL maintainers now, and I feel like we can do interesting things regarding OpenSSL maintenance, do we have any rush figuring out how to do so?
