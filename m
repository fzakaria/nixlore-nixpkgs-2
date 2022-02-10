From: "alexjp" <alexjp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kde/plasma5: 5.23.5 -> 5.24.0
Date: Thu, 10 Feb 2022 00:30:04 +0000
Message-ID: <158716.c1034353839@nixpkgs.nixlore.dev>
In-Reply-To: <158716@nixpkgs.nixlore.dev>
References: <158716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158716#issuecomment-1034353839
X-GitHub-Login: alexjp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It'd be great if anyone has any lead on which commit (if any) on master fixes the issue, I'd more than happy to backport the fix, if it's fixed

Sorry, wish I could help more, but only thing I can say is that its definitly on kf5 frameworks (not on plasma kwin or plasma at all).

Test case: 
* all stable releases of kf5 5.90 and plasma 5.24 -> bug happens (also happens with add widgets panel)
* kf5 git version and plasma 5.24 stable release -> bug is fixed (windows don't move)


Anyway ... kf5 5.91 is released in 2 days :)
