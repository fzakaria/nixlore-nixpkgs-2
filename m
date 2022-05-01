From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gcc: if isPower64, add --with-long-double-64 --without-long-double-128
Date: Sun, 01 May 2022 00:01:28 +0000
Message-ID: <170857.c1114075042@nixpkgs.nixlore.dev>
In-Reply-To: <170857@nixpkgs.nixlore.dev>
References: <170857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170857#issuecomment-1114075042
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not aware of such efforts.

I might look into writing a PR for it.

> I wouldn't expect issues from some parts being built by a bit older compiler. 

It's only a problem when there is an ABI change without a new multiarch tuple.  In theory that should never happen.  But this whole IBM long double mess appears to be a possible counterexample.
