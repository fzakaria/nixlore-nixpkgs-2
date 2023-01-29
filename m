From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: translate manpages to mdoc
Date: Sun, 29 Jan 2023 12:42:25 +0000
Message-ID: <213256.c1407653491@nixpkgs.nixlore.dev>
In-Reply-To: <213256@nixpkgs.nixlore.dev>
References: <213256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213256#issuecomment-1407653491
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ncfavier that's one of the benefits to fully supporting mandoc: it can generate pretty nice html manpages that only need a bit of styling, unlike groff which produces pretty much what you'd get on a terminal. check out [nixos-option](https://gist.github.com/pennae/3ba2cc562ff587be8bc87e64c1b05863)—it should be pretty easy to turn that into an even better page than we can produce with markdown.

of course we can also go for markdown, but generating manpages of equivalent quality from markdown would either need a *lot* of new extensions, or a number of special language tags that the renderer can pick apart (and even then we'd still need *some* new extensions). using mdoc and not degrading the quality of manpages as has happened with nix just seemed like the better option.
