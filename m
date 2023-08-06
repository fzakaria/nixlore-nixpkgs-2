From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixd: 1.2.0 -> 1.2.1
Date: Sun, 06 Aug 2023 00:36:56 +0000
Message-ID: <247344.c1666656182@nixpkgs.nixlore.dev>
In-Reply-To: <247344@nixpkgs.nixlore.dev>
References: <247344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247344#issuecomment-1666656182
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > maybe also cherry-pick that here?
> 
> I think nixd 1.2.1 already includes that fix [nix-community/nixd@c4f71ee](https://github.com/nix-community/nixd/commit/c4f71ee237124c41313e9c13a1b2c033ed26f70c)

Yes, but only for meson.build files, the packaging script here (nixpkgs) is not updated.

https://github.com/nix-community/nixd/blob/2be338120c103794d5e62c50b55a0b86f12a1578/default.nix#L48
