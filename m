From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgrss: add patch for CVE-2016-20011
Date: Sun, 25 Jul 2021 14:19:12 +0000
Message-ID: <131478.c886209006@nixpkgs.nixlore.dev>
In-Reply-To: <131478@nixpkgs.nixlore.dev>
References: <131478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131478#issuecomment-886209006
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we just mark `libgrss` as unsafe and drop it as a dependency from `tracker-miners` (by disabling it with `Dminer_rss=false`)? As far as I can see, the only app to use RSS as a source is `gnome-news` which we do not have in nixpkgs, and it's equally unmaintained to `libgrss`.

I guess let's at least merge and backport this to 21.05 for now, and we can decide on just dropping it completely later.

Also, thanks for opening the PR, I completely forgot about it in the first place!
