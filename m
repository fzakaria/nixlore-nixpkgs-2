From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libepoxy: fix build without x11 support
Date: Wed, 25 Jan 2023 22:39:59 +0000
Message-ID: <212465.c1404319544@nixpkgs.nixlore.dev>
In-Reply-To: <212465@nixpkgs.nixlore.dev>
References: <212465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212465#issuecomment-1404319544
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you rebase this on a commit that is common to both `staging` and `master`? That makes it easier to test, as I don't need to build the world.

`git merge-base origin/staging origin/master` yields 79a606608ea7e8211decfe67477e2e7d88840c5f currently.
