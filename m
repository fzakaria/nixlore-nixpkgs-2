From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kde/plasma5: 5.23.5 -> 5.24.0
Date: Tue, 08 Feb 2022 23:34:55 +0000
Message-ID: <158716.c1033169277@nixpkgs.nixlore.dev>
In-Reply-To: <158716@nixpkgs.nixlore.dev>
References: <158716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158716#issuecomment-1033169277
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it should be fixed in the next version of frameworks.
> 
> kde frameworks 5.90 and plasma 5.24 -> it happens. kde frameworks and plasma git -> it does not happen.
> 
> somewhere along the way in git, it was fixed.

Did you build and test yourself, or do you think that based on the comments on the issue? Because the devs there don't seem to use NixOS, and I think this may be a downstream issue with NixOS, so just upgrading to git wouldn't solve it. But if you have tested, then maybe it's effectively the case, and I'd proceed to bisect to try to backport the fix.
