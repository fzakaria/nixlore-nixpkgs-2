From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphviz: 2.50.0 -> 3.0.0
Date: Wed, 25 May 2022 21:50:13 +0000
Message-ID: <174495.c1137879109@nixpkgs.nixlore.dev>
In-Reply-To: <174495@nixpkgs.nixlore.dev>
References: <174495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174495#issuecomment-1137879109
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > backport staging-22.05
> > 
> > 
> > Why? We could creating a separate commit for fixing the substitution and only backport that.
> 
> so that we don't have a outdated graphviz in the latest release at release time :)

This change won't make it into release-22.05 by release time and could potentially break lots of builds.
