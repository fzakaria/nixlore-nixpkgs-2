From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (unbreak) julia: use system blas only when not darwin
Date: Sun, 28 Mar 2021 21:43:10 +0000
Message-ID: <117874.c808963996@nixpkgs.nixlore.dev>
In-Reply-To: <117874@nixpkgs.nixlore.dev>
References: <117874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117874#issuecomment-808963996
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because such changes easily generate Spagetti code and there might be other non tier 1 platforms which also need this.

Avoiding rebuilds usually just generates Spagetti code which is hard to maintain and in the end the build would have been shorter than trying to avoid the rebuild.
