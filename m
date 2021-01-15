From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: support meta.broken as a string to explain why it's broken
Date: Fri, 15 Jan 2021 11:51:35 +0000
Message-ID: <109407.c760897554@nixpkgs.nixlore.dev>
In-Reply-To: <109407@nixpkgs.nixlore.dev>
References: <109407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109407#issuecomment-760897554
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some bikeshedding:
> 
> 1. This would warrant adding of `lib.optionalBroken = cond: because: if cond then because else false;`
> 2. Also may want to just allow strings in the old attribute `meta.broken = lib.optionalBroken stdenv.isFoo "because ...";`

I like your ideas. This makes it even simpler to specify a descriptive error message.
