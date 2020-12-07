From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: add openjdk15
Date: Mon, 07 Dec 2020 17:39:30 +0000
Message-ID: <100403.c740070183@nixpkgs.nixlore.dev>
In-Reply-To: <100403@nixpkgs.nixlore.dev>
References: <100403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100403#issuecomment-740070183
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm not sure we want to maintain the approach of building an ever-growing chain of bootstrap jdks. It might make more sense to e.g. bootstrap with adoptopenjdk.
> 
> That is what we do, right? (except on i686 where adoptopenjdk is not available, according to the comment)

It's not what's done in this PR; it just does:

```
openjdk15-bootstrap = openjdk14;
```
