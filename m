From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfsprogs: 4.19 -> 5.10
Date: Fri, 25 Dec 2020 23:13:01 +0000
Message-ID: <107597.c751298620@nixpkgs.nixlore.dev>
In-Reply-To: <107597@nixpkgs.nixlore.dev>
References: <107597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107597#issuecomment-751298620
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > @TredwellGit done
> > > @lovesegfault I'll see if I can figure out what's happening with samba4Full (and scylladb). Are they actually working on master?
> > 
> > 
> > Let me check
> 
> Both are broken in master.

That's good. I mean, it isn't, but that means that this PR is not at fault.

I'll leave this open, in case anyone wants to review it or has any objections, e.g. if we should ship a newer xfsprogs than our current default kernel release or something like that.

In case no-one requests any changes, I'll merge this in 7 days (in my timezone), so on 2021-01-02. Feel free to merge it before that, but seeing as this hasn't been updated since December of 2018, there's probably no need to rush.
