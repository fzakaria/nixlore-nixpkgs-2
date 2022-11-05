From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxHeaders: fix darwin -> linux-mips cross-compilation
Date: Sat, 05 Nov 2022 07:35:03 +0000
Message-ID: <196502.c1304432305@nixpkgs.nixlore.dev>
In-Reply-To: <196502@nixpkgs.nixlore.dev>
References: <196502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196502#issuecomment-1304432305
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's a bit easier to grok what's going on with these writeTextFile snippets in the same file, since this is the only place they're used. Will definitely move them to pkgs/os-specific/darwin if they end up being needed elsewhere.
