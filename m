From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_mindustry:_126.2_=E2=86=92_139?=
Date: Sat, 29 Oct 2022 18:03:57 +0000
Message-ID: <198323.c1295921032@nixpkgs.nixlore.dev>
In-Reply-To: <198323@nixpkgs.nixlore.dev>
References: <198323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198323#issuecomment-1295921032
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also it looks like 139 is still a beta version, while 126.2 is the latest stable. Do you think we should upgrade anyway?

Oh, you're right.  It looks like the next stable release [is scheduled for 2022-11-11](https://steamcommunity.com/games/1127400/announcements/detail/3333251211861746478), 13 days from now.

It looks like the upstream project's guidance on using the beta (at least on Steam) is to require users to opt-into it, so maybe we shouldn't update the main "mindustry" package to a beta version.  Also, it seems like unnecessary churn to introduce a top-level "mindustry-beta" or "mindustry7" package just to remove it or alias it in two weeks when 7 is stabilized.

I'll hold off on this.  It was good to have figured out how to update the build process to account for the changes since 126.2.  There probably won't be any more significant changes to the build process between now and then.

I'll plan to send another PR in two weeks with the actual 7.0 stable release.  I'll leave the [chkno:mindustry-bump](https://github.com/chkno/nixpkgs/tree/mindustry-bump) branch here for anyone that wants to try the beta.

Thanks!
