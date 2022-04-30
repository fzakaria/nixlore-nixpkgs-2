From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv.mkDerivation: be less strict about check execution for cross
Date: Sat, 30 Apr 2022 09:18:20 +0000
Message-ID: <140271.c1113955763@nixpkgs.nixlore.dev>
In-Reply-To: <140271@nixpkgs.nixlore.dev>
References: <140271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140271#issuecomment-1113955763
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like the manual is failing? Not sure what the issue is there.

Yeah, it's a strange error I'll have to look into still.

> Tested out a handful of packages in pkgsCross.gnu32 and they all worked. Will probably need to see what happens on cross-trunk to see if any packages regress, and I imagine it'd be easy to manually disable cross testing for those. So this looks good to me, I say let's give it a shot

I agree, it seems like this would generally be no problem. I can imagine that there'll be some things we need to disable manually again and weird issues in `pkgsStatic` probably, but I think by doing this after 22.05, we'll be able to notice and fix most regressions pretty well.
