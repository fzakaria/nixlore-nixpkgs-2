From: "anttisoikkeli" <anttisoikkeli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roon-server: 1.8-850 -> 1.8-880
Date: Thu, 06 Jan 2022 08:57:21 +0000
Message-ID: <152251.c1006388758@nixpkgs.nixlore.dev>
In-Reply-To: <152251@nixpkgs.nixlore.dev>
References: <152251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152251#issuecomment-1006388758
X-GitHub-Login: anttisoikkeli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can try to debug this as well. Personally at least, I'm not in a hurry.

Note that reverting is not really an option. New versions of Roon Remotes (that get updated automatically in mobile devices) are not backwards compatible with the old roon-server and those can't be downgraded. We would have a broken system anyway, even if we reverted all the changes. That's why I created the issue in the first place.

I would say that let's just accept that it's broken and debug/fix this when we have time. Reverting creates just extra work without any benefits.
