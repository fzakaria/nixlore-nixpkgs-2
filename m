From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [invalid] Update default gcc from 10 to 11
Date: Sun, 31 Oct 2021 12:41:19 +0000
Message-ID: <143950.c955693313@nixpkgs.nixlore.dev>
In-Reply-To: <143950@nixpkgs.nixlore.dev>
References: <143950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143950#issuecomment-955693313
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > As an outside observer It's not clear to me how maintainers are communicated in this case if not through issues.
> 
> Usually that's something taken care of by the person who takes care of the bump. (Edit: or if you're talking about reviews, that's what ofborg does).

I'll try to rephrase the question. Let's pick specific example: gcc10 ->11 bump. Suppose I'm doing the bump (I don't have access to `hydra` or `nixpkgs`). I spent some time and found 100 (or 500) distinct broken packages that need some work to make it fixed in `nixpkgs`.

**How do I make 100 package maintainers aware of the problem?** I'd prefer not to write 100 (or 500) upstream reports/fixes and downstream fixes myself. My limit is about 20 per week.

> > My worry to dump everything into one issue is that it would require a few hundreds of packages to update. Sounds like is would generate too many issue updates for everyone involved (I assume once user is tagged on the issue they get all the updates from it).
> 
> Why even dump this into an issue if we can use Hydra for this?

Using hydra sounds great. I miss the link between "hydra detected build failure" and "package maintainer knows their package failed to build". Does hydra send build error notifications? If not how does it happen?
