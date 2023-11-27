From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Seafile 10
Date: Mon, 27 Nov 2023 18:49:56 +0000
Message-ID: <249523.c1828425423@nixpkgs.nixlore.dev>
In-Reply-To: <249523@nixpkgs.nixlore.dev>
References: <249523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249523#issuecomment-1828425423
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Doesn't this also fail with the `TypeError: Signal.__init__() got an unexpected keyword argument 'providing_args'` error?
> 
> What do we know about this? it seems like it's [django 3 vs 4 and a dependency called django-allauth](https://stackoverflow.com/questions/70466886/typeerror-init-got-an-unexpected-keyword-argument-providing-args)

Yes, seafile 10 does not support django 4. That should have been fixed with the latest rebase (at least I cannot reproduce from the branch).
Make sure you pull the latest reference (a312393f1432d5b39a7215ef8d847c13c007ede3), you might have cache somewhere.
