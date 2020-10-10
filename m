From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: 2.0.0-rc2 -> 2.0.0-rc3
Date: Sat, 10 Oct 2020 07:21:54 +0000
Message-ID: <99361.c706503261@nixpkgs.nixlore.dev>
In-Reply-To: <99361@nixpkgs.nixlore.dev>
References: <99361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99361#issuecomment-706503261
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that zfsUnstable inside the release branch exists because we also add new kernels to the release branch, and zfs (stable) was not that good in supporting new kernels, so people saw a need to use zfs unstable. That has changed, as the stable zfs branch is pretty good in support new kernels.

But yes, -rc3 should be backported, given the precedent with 2.0.0-rc1/rc2. The real question is what we do when 2.0.0 stable gets released :). Do we go back and make zfsUnstable track the zfs master branch?
