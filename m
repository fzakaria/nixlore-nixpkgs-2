From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfsprogs: 5.11.0 -> 5.13.0
Date: Sun, 17 Oct 2021 13:02:19 +0000
Message-ID: <141943.r781447569@nixpkgs.nixlore.dev>
In-Reply-To: <141943@nixpkgs.nixlore.dev>
References: <141943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141943#pullrequestreview-781447569
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[upstream changelog](https://git.kernel.org/pub/scm/fs/xfs/xfsprogs-dev.git/tree/doc/CHANGES) looks good:
- fixes some bugs
- adds some features (xfs_growfs: support shrinking unused space)
- doesn't change any default behaviour (e.g. options in mkfs)

I'll merge this after running some tests.

Reviewed-by: ajs124 <ajs124@users.noreply.github.com>
