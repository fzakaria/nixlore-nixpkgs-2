From: "sheeaza" <sheeaza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapFish: fix early variable expansion
Date: Thu, 28 Oct 2021 11:38:31 +0000
Message-ID: <143304.c953762560@nixpkgs.nixlore.dev>
In-Reply-To: <143304@nixpkgs.nixlore.dev>
References: <143304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143304#issuecomment-953762560
X-GitHub-Login: sheeaza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice catch!
> 
> 
> 
> Could you rewrite the commit message so that it follows the guidelines described in [CONTRIBUTING.md]?
> 
> 
> 
> [CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes
> 
> 
> 
> Something like:
> 
> 
> 
> > wrapFish: fix early variable expansion
> 
> >
> 
> > the bash script will retrieve the $var and cause the variable expand to empty
> 
> > add \ to prevent this, and let fish command to retrieve the variable

Ok, I will modify it later.
