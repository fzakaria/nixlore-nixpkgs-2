From: "cyntheticfox" <cyntheticfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrapProgram: preserve the original program filename
Date: Thu, 12 Jan 2023 13:51:42 +0000
Message-ID: <192086.c1380386439@nixpkgs.nixlore.dev>
In-Reply-To: <192086@nixpkgs.nixlore.dev>
References: <192086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192086#issuecomment-1380386439
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Been running into this lately, particularly thanks to Electron... (see teams-for-linux)

> > If you mean the [dynamic loader](https://linux.die.net/man/8/ld-linux) that can be changed with `patchelf`, that would only work for dynamic executables.
> 
> Would anything prevent `patchelf` from _creating_ the `.interp` section if it doesn't exist?

Afaict, it would be a little more complicated than that if I'm reading [Wikipedia - Executable and Linkable Format](https://en.wikipedia.org/wiki/Executable_and_Linkable_Format#Program_header) right with adjusting entrypoints, though it definitely sounds interesting...
