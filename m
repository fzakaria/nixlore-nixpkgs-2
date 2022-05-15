From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pandas: fix darwin build
Date: Sun, 15 May 2022 19:10:00 +0000
Message-ID: <173177.c1126998686@nixpkgs.nixlore.dev>
In-Reply-To: <173177@nixpkgs.nixlore.dev>
References: <173177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173177#issuecomment-1126998686
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assume this is just a flaky failure, because we do currently appear to have a working pandas build in the cache.

Also, this should be targeted at staging. Please see https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging to do it in the least noisy way.
