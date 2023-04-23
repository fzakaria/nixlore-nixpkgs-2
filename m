From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: add depsBuildHost depsHostTarget
Date: Sun, 23 Apr 2023 23:59:06 +0000
Message-ID: <227502.r1397012362@nixpkgs.nixlore.dev>
In-Reply-To: <227502@nixpkgs.nixlore.dev>
References: <227502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227502#pullrequestreview-1397012362
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Obviously this should wait until after 23.05.

I also think we should merge a treewide `sed -i` search-and-replace simultaneously with this PR.  We're going to get a lot of breakage either way, but if the treewide is done at the same time we'll get *easier to diagnose* breakage.

Reviewed-by: ghost <ghost@users.noreply.github.com>
