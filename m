From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add ensureRoles option to ensureUsers
Date: Sat, 28 Oct 2023 14:16:29 +0000
Message-ID: <252071.c1783825930@nixpkgs.nixlore.dev>
In-Reply-To: <252071@nixpkgs.nixlore.dev>
References: <252071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252071#issuecomment-1783825930
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Unfortunately, I have neither the time nor the patience to come up with a proper solution, getting it reviewed (potentially months), dealing with the inevitable bikeshedding, etc.
> 
> It's unfortunate because as we are running this immediate PostgreSQL 15 problem, us, contributors, were examining your solution as the most promising one for expedited review and merge. But it's fair.

I was probably a bit harsh, I apologise. I was just agitated.

As far as I understood, this solution can't be used to fix the pg15 problem in an elegant way, which is why I closed it.
It's about role membership, not user permissions. Unless I'm missing something?
