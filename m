From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "zfs: unlock for 5.15"
Date: Tue, 16 Nov 2021 22:49:24 +0000
Message-ID: <146310.c970761016@nixpkgs.nixlore.dev>
In-Reply-To: <146310@nixpkgs.nixlore.dev>
References: <146310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146310#issuecomment-970761016
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > After having my zfs partition borked from the SEEK_HOLE issue, I'm apprehensive about pushing the bounds of zfs. I would like to be more on the side of caution. Especially since data integrity is the first priority for anything.
> 
> That was a zfs bug and not a compatibility issue: [openzfs/zfs#11900](https://github.com/openzfs/zfs/issues/11900)

Although I absolutely agree, it still makes me more risk adverse.
