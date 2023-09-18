From: "natto1784" <natto1784@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: add libcxxabi include flag for LLVM
Date: Mon, 18 Sep 2023 01:12:51 +0000
Message-ID: <255488.c1722636468@nixpkgs.nixlore.dev>
In-Reply-To: <255488@nixpkgs.nixlore.dev>
References: <255488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255488#issuecomment-1722636468
X-GitHub-Login: natto1784
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Let's do this
> 
> TODO remove now should be unnecessary postInstalls from all libcxxabi's

Assuming this is redundant
```nix
 install -m 644 ../../${pname}/include/${if stdenv.isDarwin then "*" else "cxxabi.h"} "$dev/include"
```
I am curious as to why is everything installed from the $src itself for darwin but not other platforms



> @natto1784 do you want to re-sign the first commit before merge.
> 
> CC @pwaller

Oh yeah sure
