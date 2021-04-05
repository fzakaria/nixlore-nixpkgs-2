From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Backport_=E2=80=98Add_=E2=80=9Cplace-cursor-at?= =?utf-8?q?=E2=80=9D_to_top-level_packages=E2=80=99_to_=E2=80=98release-20?= =?utf-8?q?.09=E2=80=99_branch?=
Date: Mon, 05 Apr 2021 23:10:06 +0000
Message-ID: <118626.c813701399@nixpkgs.nixlore.dev>
In-Reply-To: <118626@nixpkgs.nixlore.dev>
References: <118626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118626#issuecomment-813701399
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@unclechu okay, so the problem is that at the time the `haskellPackages` set was generated on 20.09, `place-cursor-at` wasn't available in hackage yet. This is not something easily fixable without introducing a lot of updates in `haskellUpdates` which are breaking ones which would be disallowed in NixOS stable.

We would of course work around that possibly, but it wouldn't be a real backport anymore.

How important is that backport?
