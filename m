From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package removal request
Date: Wed, 04 Aug 2021 20:05:37 +0000
Message-ID: <132610.c892938188@nixpkgs.nixlore.dev>
In-Reply-To: <132610@nixpkgs.nixlore.dev>
References: <132610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132610#issuecomment-892938188
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we may be able to extract/wrap the appimage and use that

It used to be, but I'm not a fan of it because,
1. It pulls tons of unnecessary dependencies and makes the closure quite huge.
2. We do have access to the source, building from source should be generally preferred rather than from trusting upstream binaries.

I think we could remove the patch and try to bit-by-bit reproduce the same binary as the official release to match the hash. It may take some work. But I may not be familiar enough with .NET build system. Also @notgne2 for help.
