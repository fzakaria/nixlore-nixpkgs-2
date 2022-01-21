From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc8107: fix seperate bin outputs on aarch64-darwin
Date: Fri, 21 Jan 2022 18:01:32 +0000
Message-ID: <154046.c1018738731@nixpkgs.nixlore.dev>
In-Reply-To: <154046@nixpkgs.nixlore.dev>
References: <154046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154046#issuecomment-1018738731
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good to me, a couple of things, though:
> 
> Commit message should start with `haskell.compiler.ghc8107: `

Commit message fixed.

> I obviously haven't tested this, can someone build the following packages on `aarch64-darwin` to test:
> 
>     * only separate data output (e.g. `gopher-proxy`)

Builds fine.

>     * separate bin and data output (e.g. `niv`)

Builds fine
 
>     * separate bin output only (e.g. `ghcid`)

Builds fine.

One thought I did have: Presumably this same issue exists on `aarch64-linux` too.  Should we also be applying this fix for that system?
