From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-modules/packages: Improve `checkFlags` handling
Date: Mon, 02 May 2022 01:11:58 +0000
Message-ID: <171177.c1114400776@nixpkgs.nixlore.dev>
In-Reply-To: <171177@nixpkgs.nixlore.dev>
References: <171177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171177#issuecomment-1114400776
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Converting this to a draft/wip so it isn't prematurely merged, I'll review in the next day or two.

A few comments:
- Needs to go to `staging` and not `master` due to the number of rebuilds
- These changes should also be applied to `buildGoPackage` as well to keep them in sync.
- Probably wait to merge this after 22.05 branch off so any problems with it don't interfere with the release or end up needing to be backported, etc. 

cc @mmlb You may be interested in this?
