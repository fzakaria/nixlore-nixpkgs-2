From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamin: Fix cross compiling issues
Date: Wed, 02 Sep 2020 07:13:30 +0000
Message-ID: <96903.c685401890@nixpkgs.nixlore.dev>
In-Reply-To: <96903@nixpkgs.nixlore.dev>
References: <96903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96903#issuecomment-685401890
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the contribution. Is there something specific you need gamin for? I would rather just drop this package since upstream is dead and we would have to maintain our fork here.

No, it just comes up in the dependency chain of my configuration, probably through the `gnome2` reference in `openjdk` via `gvfs`.
A quick search shows that gamin is still referenced by a couple of packages. I don't know how feasible it is to remove it short term.
