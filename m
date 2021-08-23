From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] glibc: 2.33-108 -> 2.34-115
Date: Mon, 23 Aug 2021 17:59:52 +0000
Message-ID: <133431.c903989303@nixpkgs.nixlore.dev>
In-Reply-To: <133431@nixpkgs.nixlore.dev>
References: <133431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133431#issuecomment-903989303
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if it's good to test them separately and then merge without testing those two updates together.

I haven't taken a close look at bintuils, but considering that I even had to do some workarounds to get gcc building (yay, compatibility), I guess this will take a while (no idea if it'll land in 21.11), so it's rather likely that this will be here for a while after a `git pull upstream staging --rebase` for a while :) 

> Quick look: the bootstrapping change is OK-ish, I think. The rest seems good.

OK, great! :) 

> I'm not sure why diffutils update was included

With this change, the package compiled again (but good point, should perhaps add a note to the commit message).

>  Nit: 2.33-master.patch.gz should be deleted

Oh, good point :)
