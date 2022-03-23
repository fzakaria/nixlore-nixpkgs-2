From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pxz: use upstream's Makefile
Date: Wed, 23 Mar 2022 04:09:00 +0000
Message-ID: <165264.c1075894285@nixpkgs.nixlore.dev>
In-Reply-To: <165264@nixpkgs.nixlore.dev>
References: <165264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165264#issuecomment-1075894285
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is sort of out-of scope for this PR, but what's the use of pxz, nowadays? xz has had support for parallel compression for years.

I have a few scripts that are using it. I didn't know that xz supported parallel ops, so at least in my case it would be a matter of changing those scripts.
