From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels: patch out nvme regression on 2017ish Dell laptops
Date: Mon, 18 Sep 2023 16:13:05 +0000
Message-ID: <255824.c1723826678@nixpkgs.nixlore.dev>
In-Reply-To: <255824@nixpkgs.nixlore.dev>
References: <255824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255824#issuecomment-1723826678
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Inclined to accept this since OpenSUSE has also reverted, but I'm a bit nervous that this was reported a month ago and still nothing has happened upstream AFAICT?
> > 
> > 
> > I think that one of their hands isn't talking to the other, probably because lkml is a pain so the users and packagers didn't write in the thread. They could probably use a message reiterating that opensuse reverted downstream, including the bugzilla link, and that it is not just one weird hardware combo and happens to all copies of that laptop model.
> 
> How about submitting a revert patch upstream, pointing this out, and linking to the previous LKML and Bugzilla discussion?

I think I am hilariously more able to use git-send-email than I am able to practically send replies to the list so I may well do that today.
