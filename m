From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update mongodb to 4.4/5.0
Date: Tue, 28 Dec 2021 17:57:18 +0000
Message-ID: <137939.c1002219586@nixpkgs.nixlore.dev>
In-Reply-To: <137939@nixpkgs.nixlore.dev>
References: <137939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137939#issuecomment-1002219586
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Would this build with boost 1.77 instead of 1.76? #138309 has finally made its way into master.
> > 
> > 
> > I would assume so. I'll check later.
> 
> Works with boost 1.77. So we could just point to boost once #138309 makes it to master and boost 1.77 is the default. As far as I'm concerned this is ready to go after a rebase. Happy for further improvements/comments. @adrian-gierakowski @otavio @SuperSandro2000 What do you think?

Just saw that #138309 is already in master. So in theory we could use 1.77 already. But looking at older versions of the package it seems to be the case that all of them were specified with the minimum required boost, so I'll just leave everything as it is.
