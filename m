From: "TeeraAskort" <TeeraAskort@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update GDM 42.0 due to bug with multiple displays
Date: Sat, 04 Jun 2022 17:32:34 +0000
Message-ID: <175920.c1146656049@nixpkgs.nixlore.dev>
In-Reply-To: <175920@nixpkgs.nixlore.dev>
References: <175920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175920#issuecomment-1146656049
X-GitHub-Login: TeeraAskort
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't find an specific issue, but the problem was solved upon adopting the new commit, so maybe the issue was solved when solving the nvidia problems.
To reproduce the issue it's as simple as connecting a new display to a laptop or changing the input on the display to the computer, then it will instantly go to the login page and extensions will stop working.
On 42 release I was monitoring every single change on other distros and when they adopted this new commits the problem stopped altogether [Commit 1](https://gitlab.gnome.org/GNOME/gdm/-/commit/dba05ca9da4200eb789a87a4493a090d2ce5d224) [Commit 2](https://gitlab.gnome.org/GNOME/gdm/-/commit/c1e1abf312cde2ffb77d0242b161c57d962b8e3f).
Maybe I'm just wrong in identifying the issue as a GDM bug, but it pretty sure has happened to me on the latest 22.05 nixos release.
