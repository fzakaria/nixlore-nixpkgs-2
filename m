From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: fix sparse checkout
Date: Mon, 01 Aug 2022 06:08:47 +0000
Message-ID: <183189.c1200752394@nixpkgs.nixlore.dev>
In-Reply-To: <183189@nixpkgs.nixlore.dev>
References: <183189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183189#issuecomment-1200752394
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some things from that manual section I'd say we care about:

- It's slow
- It's deprecated
- Ensuring patterns are quoted properly is hard (maybe this is already solved in nixpkgs)

But maybe we can do it for now. I'd say it's a good opportunity to switch over to cone mode too though. Do consider those things. Especially it being deprecated may bite in the future.
