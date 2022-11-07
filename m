From: "anka-213" <anka-213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs/doc/stdenv: fix admonition class
Date: Mon, 07 Nov 2022 23:16:13 +0000
Message-ID: <200089.c1306352702@nixpkgs.nixlore.dev>
In-Reply-To: <200089@nixpkgs.nixlore.dev>
References: <200089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200089#issuecomment-1306352702
X-GitHub-Login: anka-213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a few other places in the docs that also has the pattern `:::{` (without a space), most were added since the last build of [https://ryantm.github.io/nixpkgs/](https://ryantm.github.io/nixpkgs/):
- https://github.com/NixOS/nixpkgs/blob/46d7d19c1ba11ff37bf3f2c6b5a096f02120d48c/doc/builders/images/portableservice.section.md#L18
- https://github.com/NixOS/nixpkgs/blob/46d7d19c1ba11ff37bf3f2c6b5a096f02120d48c/doc/builders/images/portableservice.section.md#L40
- https://github.com/NixOS/nixpkgs/blob/46d7d19c1ba11ff37bf3f2c6b5a096f02120d48c/doc/builders/images/portableservice.section.md#L79
- https://github.com/NixOS/nixpkgs/blob/46d7d19c1ba11ff37bf3f2c6b5a096f02120d48c/doc/contributing/coding-conventions.chapter.md#L492


I haven't managed to get mmdoc running on my computer, so I can't test if it breaks on those too
