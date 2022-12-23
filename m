From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: document what `scriptArgs` is for
Date: Fri, 23 Dec 2022 11:51:48 +0000
Message-ID: <207268.c1363888471@nixpkgs.nixlore.dev>
In-Reply-To: <207268@nixpkgs.nixlore.dev>
References: <207268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207268#issuecomment-1363888471
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not necessarily

Well, if we want this to work with a footer (I'm assuming you're talking about https://pandoc.org/MANUAL.html#reference-links), the manpage references must have that shape, so we'd need a step that converts `` {manpage}`foo` `` to `[foo]` *in Markdown*, before we append the footer and render to HTML. But at that point it seems easier to just do the conversion from `` {manpage}`foo` `` to `<a href=...>foo</a>` directly, as a filter in the Markdown → HTML pipeline (as is currently done in the Markdown → DocBook pipeline).
