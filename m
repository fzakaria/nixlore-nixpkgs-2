From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: protect wildcards in flags
Date: Sun, 17 Sep 2023 23:44:14 +0000
Message-ID: <255208.c1722600529@nixpkgs.nixlore.dev>
In-Reply-To: <255208@nixpkgs.nixlore.dev>
References: <255208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255208#issuecomment-1722600529
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The makeBinaryWrapper CLI is wrong: it should only take one flag per `--add-flags` argument, so as to allow whitespace. This is different from the makeWrapper CLI, which expects shell expressions so you can always pass quoted strings.
> > Nevertheless this change is obviously good.
> 
> yes if possible doing that change at the same time as this one will reduce rebuilds

rebuilds don't matter on staging as the builds are batched, every staging rebuilds everything anyway.
