From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Sat, 16 Sep 2023 13:26:02 +0000
Message-ID: <247766.c1722230155@nixpkgs.nixlore.dev>
In-Reply-To: <247766@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#issuecomment-1722230155
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/pull/247766#issuecomment-1706776308

Okay I finally got around to try the cairo thing again. I re-added the cairo bump. My laptop is on 03842d4d7579a52140d64e5a8f1b961f147911ec now. While `nixosTests.gnome` still fails on 5777c0dfc43153e12acf5ad1dcd14ded31daacfa (cairo 1.17.8) and still passes on e4eb4e630558c483eb0009db2c3ee5c2c05fd125 (cairo 1.17.6) (I am keeping `nixosTests.gnome.driver` store path for these 2 commits locally), this is passing on 03842d4d7579a52140d64e5a8f1b961f147911ec (cairo 1.17.9-unstable), I will rather believe the nixpkgs rebase saves the world here. 

(I try to do the next rebase ... in a week)
