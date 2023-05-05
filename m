From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: accept *-unknown-elf triples
Date: Fri, 05 May 2023 23:05:05 +0000
Message-ID: <230160.c1536881741@nixpkgs.nixlore.dev>
In-Reply-To: <230160@nixpkgs.nixlore.dev>
References: <230160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230160#issuecomment-1536881741
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> works for me, but I am confused by line 438

That just defaults the "kernel" attribute to "none" if it doesn't end up being set by the last field of the triple (because it encodes ABI instead).
