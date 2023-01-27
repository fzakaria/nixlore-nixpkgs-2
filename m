From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poke: 2.4 -> 3.0
Date: Fri, 27 Jan 2023 08:24:47 +0000
Message-ID: <212675.c1406169850@nixpkgs.nixlore.dev>
In-Reply-To: <212675@nixpkgs.nixlore.dev>
References: <212675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212675#issuecomment-1406169850
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The build seems to fail on aarch64-darwin.
> 
> Yeah, due to `staging` target it times out building `llvm`: `error: building of '/nix/store/q2cwsidw0a2041pgxp6ir9dxz2z8mfbn-llvm-11.1.0.drv!lib,out' from .drv file timed out after 3600 seconds`.
> 
> Switched to `draft` for now.

Indeed, but I mean that it fails even when it is rebased on master...
