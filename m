From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: Fix overriding with overlay-style stdenv
Date: Tue, 20 Aug 2024 13:47:38 +0000
Message-ID: <225051.c2298908086@nixpkgs.nixlore.dev>
In-Reply-To: <225051@nixpkgs.nixlore.dev>
References: <225051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225051#issuecomment-2298908086
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `nixpkgs-manual` fails to build due to this change:

https://github.com/NixOS/nixpkgs/blob/bbbd473f8de5365997c923c58f98901cf7a76cce/doc/languages-frameworks/go.section.md#L94

The parentheses ought to be curly braces. I've opened PR #336061 to fix it.
