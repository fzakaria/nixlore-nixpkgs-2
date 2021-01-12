From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [20.09] Backport ZFS update in preparation for 5.10 bump
Date: Tue, 12 Jan 2021 14:29:02 +0000
Message-ID: <108944.r566324628@nixpkgs.nixlore.dev>
In-Reply-To: <108944@nixpkgs.nixlore.dev>
References: <108944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108944#pullrequestreview-566324628
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, as this is effectively just bumping the unstable version from 2.0.0 to 2.0.1

future facing, we may want to leverage my `kernelOlder` and `kernelAtLeast` function to determine the compatible range. The current logic of specifying only one version seems very limited.

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
