From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfsprogs: fix musl build
Date: Sun, 17 Oct 2021 06:16:06 +0000
Message-ID: <141922.c945056973@nixpkgs.nixlore.dev>
In-Reply-To: <141922@nixpkgs.nixlore.dev>
References: <141922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141922#issuecomment-945056973
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, apparently this patch has already been upstreamed as of v5.12 (https://git.kernel.org/pub/scm/fs/xfs/xfsprogs-dev.git/commit/include/linux.h?id=3a882f0a595849e063af58b91958b235cb320f59). I thought it hadn't because the Alpine revision I'm pulling from is already on v5.13; it looks like their patch still applies successfully but is no longer needed.

I will open a followup PR to update the package and remove the patch.
