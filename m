From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netpbm: 10.97.4 -> 11.0.0
Date: Thu, 29 Sep 2022 18:01:14 +0000
Message-ID: <163415.r1125775378@nixpkgs.nixlore.dev>
In-Reply-To: <163415@nixpkgs.nixlore.dev>
References: <163415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163415#pullrequestreview-1125775378
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`diffoscope` is already broken on master, other packages seem to be OK (see above for `cqrlog`). The changelog mentions several security fixes, so let's merge it. This is vaguely on my radar because Singular uses netpbm for docbuilding.

Reviewed-by: collares <collares@users.noreply.github.com>
