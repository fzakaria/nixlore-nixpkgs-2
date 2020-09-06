From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/59] Qt 5.15.0
Date: Sun, 06 Sep 2020 11:26:39 +0000
Message-ID: <97242.c687762729@nixpkgs.nixlore.dev>
In-Reply-To: <97242@nixpkgs.nixlore.dev>
References: <97242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97242#issuecomment-687762729
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first iteration of this pull request accidentally changed the hashes of `qt512.qtbase` and `qt514.qtbase`, but I think that is fixed now. I also pinned all the broken packages to Qt 5.14; I think some of them were broken in `master`, too, but at least now they aren't more broken.
