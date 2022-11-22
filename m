From: "notmysegv" <notmysegv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sapling: init at 0.1.20221118-210929-cfbb68aa
Date: Tue, 22 Nov 2022 16:30:15 +0000
Message-ID: <201798.c1323940223@nixpkgs.nixlore.dev>
In-Reply-To: <201798@nixpkgs.nixlore.dev>
References: <201798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201798#issuecomment-1323940223
X-GitHub-Login: notmysegv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ```
> > abort: No such file or directory: /nix/store/kjlzi41rbd36gq78h0balmwqk8fmd0gj-python3.10-sapling-0.1.20221118-210929-cfbb68aa/lib/python3.10/site-packages/edenscm/commands/../../edenscm-isl/run-isl
> > ```
> 
> Ugh, actually this is rough and worth fixing IMO. The web interface is literally the best part of the whole thing, it's incredible. Maybe I can patch this in myself...
> 
> If it's ridiculously complex to add to the package I guess we can hold off. But if it's a *little* complex, it might be worth it now. The web interface really is that good.

Hard agree! It's fantastic, I've grown to love it myself!

I'm personally worried that if this is merged without it working people might think it's a bug and not intended - especially when the web interface is such a large selling point for Sapling

I understand however that this is already a very complex derivation - and my best wishes go to everyone who's already put time and effort into packaging it 😁
