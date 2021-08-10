From: "hrhino" <hrhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.05] betterlockscreen 3.2.0 -> 4.0.0
Date: Tue, 10 Aug 2021 19:48:27 +0000
Message-ID: <133404.c896271705@nixpkgs.nixlore.dev>
In-Reply-To: <133404@nixpkgs.nixlore.dev>
References: <133404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133404#issuecomment-896271705
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for your Feedback, split the commits and fixed the wrong hook. Please also note #133417 to fix it in master which got already merged.

Gah! I missed that this was a backport. Ah well; sorry. I think the hook change should also be backported? I'm not a release manager; probably someone with merge bits will have to opine here.

> It's really wanted that way because Arch Linux populates i3lock-color as i3lock and this caused a high support come up...

Hm fair; I think you just need to add that `$` to `i3lockcolor_bin` so it checks for the right thing (`i3lock-color` not `i3lockcolor_bin`)
