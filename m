From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.customisation: uncurry makeScopeWithSplicing
Date: Fri, 28 Jul 2023 21:04:47 +0000
Message-ID: <245824.c1656334214@nixpkgs.nixlore.dev>
In-Reply-To: <245824@nixpkgs.nixlore.dev>
References: <245824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245824#issuecomment-1656334214
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is not okay, this is a breaking change to `lib` which breaks all third-party uses of it

You're right.  For some reason I thought `makeScopeWithSplicing` was added recently, but I was wrong about that.

Will revert and reintroduce with a new name for the uncurried version.
