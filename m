From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniplayer: init at 1.7.0
Date: Fri, 09 Sep 2022 10:49:30 +0000
Message-ID: <190380.c1241817404@nixpkgs.nixlore.dev>
In-Reply-To: <190380@nixpkgs.nixlore.dev>
References: <190380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190380#issuecomment-1241817404
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Fails to start for me
> 
> Yep, looks like it only works for 3.9. I've disabled it for 3.10 for now.
> 
> > Since this is a Python application and not a module, shouldn't this be just called `miniplayer` instead of `python3Packages.miniplayer`?
> 
> I'm not exactly sure how to do that. I'm not sure it would be correct to move that to `all-packages.nix`. Making it an alias somehow could work though.

I guess all-packages.nix would be nice. You could have a look there for other Python applications
