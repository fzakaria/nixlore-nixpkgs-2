From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hnix: unbreak
Date: Wed, 05 May 2021 11:36:40 +0000
Message-ID: <121668.c832618858@nixpkgs.nixlore.dev>
In-Reply-To: <121668@nixpkgs.nixlore.dev>
References: <121668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121668#issuecomment-832618858
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I mean this probably could have been done with fetchPatch, but since we will rip this out on the next hnix release, I don‘t care.
> 
> It can't unless you apply like 5 intermediate patches since the PR patch doesn't apply.

I had a look at it and thought it could be done by preprocessing the patch to only apply to those two files.
