From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] libGL: use headers from glvnd
Date: Mon, 05 Apr 2021 14:17:54 +0000
Message-ID: <118479.c813416394@nixpkgs.nixlore.dev>
In-Reply-To: <118479@nixpkgs.nixlore.dev>
References: <118479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118479#issuecomment-813416394
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat what's your opinion on this?

> There's quite a few packages that depend on mesa because require libgbm. This is still a bit of a problem because mesa.dev still depends on the mesa drivers. Maybe it would be good to extract libgbm to a separate derivation, or make extra outputs for gbm and gbmdev.

I was wondering about that too. Two additional Mesa outputs certainly have a cost in terms of complexity but then again a separate `libgbm` package would be nice. But in any case we should avoid adding that to this PR as things are already complicated enough (a dedicated issue(/PR) would IMO be nice though).
