From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Mon, 06 Nov 2023 09:36:21 +0000
Message-ID: <247766.c1794417450@nixpkgs.nixlore.dev>
In-Reply-To: <247766@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#issuecomment-1794417450
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This branch is still [8928 commits behind](https://github.com/NixOS/nixpkgs/compare/gnome...master) master. I did not move to new base yet since I think `@jtojnar` is the main one pushing/reviewing at this point and randomly introducing mass rebuilds can lead to bad experience, the 3 cogl commits above are basically serve as a hint for whoever do the next rebase to handle that properly.

I believe #257301 have covered all the fixes here and all libGL commits will be gone when [actual rebase happens](https://github.com/NixOS/nixpkgs/pull/247766#issuecomment-1793739510).
