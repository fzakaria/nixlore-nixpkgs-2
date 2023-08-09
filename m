From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.bitsandbytes: 0.38.0 -> 0.41.0
Date: Wed, 09 Aug 2023 20:39:40 +0000
Message-ID: <248176.r1570515173@nixpkgs.nixlore.dev>
In-Reply-To: <248176@nixpkgs.nixlore.dev>
References: <248176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248176#pullrequestreview-1570515173
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This LGTM! I didn't build it locally but I looked at the code and also peeked at some of the files in the source repository.

Can you also do me a favor and add `wheel` to the nativeBuildInputs list? I'm trying to make this explicit for only the projects that use setuptools so that projects that use flit, hatchling, poetry, etc. no longer need it anymore.

Reviewed-by: tjni <tjni@users.noreply.github.com>
