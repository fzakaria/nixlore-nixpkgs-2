From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrapProgram: preserve the original program filename
Date: Thu, 29 Sep 2022 20:42:18 +0000
Message-ID: <192086.c1262792369@nixpkgs.nixlore.dev>
In-Reply-To: <192086@nixpkgs.nixlore.dev>
References: <192086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192086#issuecomment-1262792369
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but what about creating an alternative ELF interpreter that does the wrapping instead?

I don't understand how this works but it sounds promising.
Would this require patching the kernel or changing the magic string from ELF to something else? The binaries needs to work outside NixOS too...

EDIT:

If you mean the [dynamic loader](https://linux.die.net/man/8/ld-linux) that can be changed with `patchelf`, that would only work for dynamic executables.
