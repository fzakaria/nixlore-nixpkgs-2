From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prisma-engines: add missing dependency
Date: Tue, 17 Jan 2023 16:26:49 +0000
Message-ID: <211099.c1385689422@nixpkgs.nixlore.dev>
In-Reply-To: <211099@nixpkgs.nixlore.dev>
References: <211099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211099#issuecomment-1385689422
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The commit message isn't in line with [our guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes).

I'm _always_ screwing that up. Sorry about that.

> I'd suggest something like `prisma-engines: add missing dependency` or something better if you can think of one (just need to include that prefix).

That was a good suggestion. I stole it.


> Also: just in case you were wondering, this was caused by #207804.

Ahhhh. Thanks! It's a shame that managed to get merged without detecting build failures for dependent packages like this one :/ .
