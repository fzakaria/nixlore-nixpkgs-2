From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Tue, 19 Jan 2021 13:49:03 +0000
Message-ID: <100655.c762850269@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-762850269
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm pretty sure that this part isn't right. The interoperable paths from https://sourceware.org/glibc/wiki/ABIList are `/lib/ld-linux.so.2` for i386, and `/lib64/ld-linux-x86-64.so.2` for x86_64.

and

> Sorry, this is not really negotiable.

I'm the one sorry, I worded myself very poorly. What meant was something like "Shouldn't there be more paths here? Aren't there other distributions besides NixOS that do this differently?", but if it's actually standard, that's better, I can just accommodate for it in the sysroot. Shouldn't be too hard either.

With that, we remove 1 commit from steam-runtime-tools, which brings us to just 3.
