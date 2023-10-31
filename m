From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xxd: reduce closure size by splitting it into it's own output
Date: Tue, 31 Oct 2023 00:18:58 +0000
Message-ID: <254766.c1786243407@nixpkgs.nixlore.dev>
In-Reply-To: <254766@nixpkgs.nixlore.dev>
References: <254766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254766#issuecomment-1786243407
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some uses of using the vim package for xxd https://github.com/search?q=NOT+is%3Afork+lang%3Anix+%2Fvim.%2Bxxd%2F&type=code

Maybe add a stub that errors with a message to use the xxd package

Needs a release note


CC @matthewbauer who removed the separate xxd package https://github.com/nixos/nixpkgs/commit/2f523dd9a48112d878b65877c8ea923c63321fb4
