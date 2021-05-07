From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: C compiler doesn't find xmmintrin.h on aarch64 when compiling haskellPackages.crc32c
Date: Fri, 07 May 2021 15:23:30 +0000
Message-ID: <122014.c834518756@nixpkgs.nixlore.dev>
In-Reply-To: <122014@nixpkgs.nixlore.dev>
References: <122014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122014#issuecomment-834518756
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > (Personally I think I've seen enough that I would probably not use this library, as checksums are often quite important and this library does not seem well-organized or well-tested.)
> 
> I agree. It may be more productive to mark `crc32c` as broken on `aarch64` and move on…

That does seem like a safe default until upstream has addressed the issues themselves.
