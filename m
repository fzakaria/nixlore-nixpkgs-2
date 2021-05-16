From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Sun, 16 May 2021 04:39:41 +0000
Message-ID: <105026.c841765278@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-841765278
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I've been a bit busy lately.

> > I'm running into problems cross compiling the bootstrap tools with the new clang changes from #111487.
> 
> Have you had any luck with this? I'm seeing a bunch of cross-compiling PRs from @Ericson2314 and wondering if these address the issue. #122399 should've addressed https://github.com/NixOS/nixpkgs/pull/111487/files#r624468743.

That looks good, it should make the existing bootstrap tools work again.

> @thefloweringash any chance for a rebase?

I'm currently working on a rebase. The new llvm changes have improved things immensely.
