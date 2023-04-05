From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-gadget: 0.14.0 -> 0.15.0
Date: Wed, 05 Apr 2023 19:22:28 +0000
Message-ID: <224819.c1498000280@nixpkgs.nixlore.dev>
In-Reply-To: <224819@nixpkgs.nixlore.dev>
References: <224819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224819#issuecomment-1498000280
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh right, upstream uses `-extldflags '-static'`[^1]  and `withoutebpf`[^2] with `CGO_ENABLED=0`[^3].
Guess this works as well.
Nice catch.

But please don't forget to squash and reword your commit :) 


[^1]: https://github.com/inspektor-gadget/inspektor-gadget/blob/541f22ef10294aef62d19855cf8e8855bc45aecb/Makefile#L51
[^2]: https://github.com/inspektor-gadget/inspektor-gadget/blob/541f22ef10294aef62d19855cf8e8855bc45aecb/Makefile#L119
[^3]: https://github.com/inspektor-gadget/inspektor-gadget/blob/541f22ef10294aef62d19855cf8e8855bc45aecb/Makefile#L116
