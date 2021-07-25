From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document unwritten rule of backporting to stable
Date: Sun, 25 Jul 2021 02:57:20 +0000
Message-ID: <118222.c886139320@nixpkgs.nixlore.dev>
In-Reply-To: <118222@nixpkgs.nixlore.dev>
References: <118222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118222#issuecomment-886139320
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > of course, security trumps all. If a security patch his unlikely to occur for the version that's on stable, then I would rather have some people have some accidental breakage than have their system vulnerable.
> 
> I disagree with the notion that "security trumps all". Your statement suggests that security-related changes have a special pass for breaking things.

I guess i didn't do a good job at defining what I mean, there will be some wiggle-room for severity.  There's a very large difference between remote access / privilege escalation and a timing attack which is hard to replicate outside of a very controlled environment.

For security in this case, I mean the vulnerabilities which usually make headlines, however, they usually also have patches available. Generally we merge these directly to master or the release channel, so I probably could not have bothered mentioning anything.
