From: "water-sucks" <water-sucks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: init at 0.17.0
Date: Mon, 02 Oct 2023 22:33:12 +0000
Message-ID: <258341.c1743862961@nixpkgs.nixlore.dev>
In-Reply-To: <258341@nixpkgs.nixlore.dev>
References: <258341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258341#issuecomment-1743862961
X-GitHub-Login: water-sucks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > I was trying to package this from source but they don't commit the lockfiles (`package.lock`) :/ .
> > 
> > 
> > You can still package it by creating your own lock files. (Though I'd file an upstream issue and see if they'd add them)
> 
> I just sent a PR fixing that [usebruno/bruno#293](https://github.com/usebruno/bruno/pull/293)

I'll repackage this with `buildNpmPackage` if this is accepted. Thanks for that!
