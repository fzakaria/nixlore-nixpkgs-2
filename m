From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] r-modules: R bioc updater revised
Date: Sun, 12 Sep 2021 03:54:14 +0000
Message-ID: <127790.c917545581@nixpkgs.nixlore.dev>
In-Reply-To: <127790@nixpkgs.nixlore.dev>
References: <127790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127790#issuecomment-917545581
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested some of the changes that @jbedo flagged, and found that they were not helping. I think I added them at a time when I was trying to update the package set over a flakey internet connection. When a package couldn't be downloaded, R didn't crash, it just returned an SHA of NULL. 

I have removed the changes, because they were not an attempt to make the package update script robust to poor internet, they were just hacks to get it to "pass" while still failing.

For the same reasons, I have reverted all the language documentation changes.

I believe this is ready to merge. As a bonus from testing, I have a bumped package set ready to put into a PR.
