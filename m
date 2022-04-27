From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimetic: fix build with gcc 11
Date: Wed, 27 Apr 2022 15:33:53 +0000
Message-ID: <170499.c1111148941@nixpkgs.nixlore.dev>
In-Reply-To: <170499@nixpkgs.nixlore.dev>
References: <170499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170499#issuecomment-1111148941
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixed by fa5f78712ddf6e4da638646ca4e15d4952f3beba on master but it's not fixed on the release branch.

This is yet another example of `mmap` breaking things when `read`/`write` would have worked just as well.
