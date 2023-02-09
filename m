From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix Rust sysroot
Date: Thu, 09 Feb 2023 15:33:12 +0000
Message-ID: <215408.c1424382566@nixpkgs.nixlore.dev>
In-Reply-To: <215408@nixpkgs.nixlore.dev>
References: <215408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215408#issuecomment-1424382566
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, lastly: why is this a draft, does it not work/does more need to be done to get this up to shape?

I am still a bit uncertain about the `#![no_std]` in https://github.com/NixOS/nixpkgs/pull/215408/commits/4cfc9ed1b1bc4dcd1ddc47fc0d387d8f94f2ef39 - the sysroot is used for core, alloc, compiler_builtins but not std, right?
