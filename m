From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc/common: add disableGdbPlugin option
Date: Wed, 22 Feb 2023 08:17:42 +0000
Message-ID: <216237.r1308722342@nixpkgs.nixlore.dev>
In-Reply-To: <216237@nixpkgs.nixlore.dev>
References: <216237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216237#pullrequestreview-1308722342
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ah, early linking of `libstdc++` makes sense. Yeah, disabling it early if needed is the simplest.

Generally, I saw the `--with-stage1-libs=` flag that might allow a similar kind of tweaking. But it's probably more fragile as it needs an exhaustive (AFAIU) list of libraries upfront.

Reviewed-by: trofi <trofi@users.noreply.github.com>
