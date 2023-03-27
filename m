From: "mayjs" <mayjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: 2.10.4 -> 2.10.18
Date: Mon, 27 Mar 2023 20:21:36 +0000
Message-ID: <223134.c1485813391@nixpkgs.nixlore.dev>
In-Reply-To: <223134@nixpkgs.nixlore.dev>
References: <223134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223134#issuecomment-1485813391
X-GitHub-Login: mayjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I recommend you change the hash for darwin from the 32 bit `sha256-18xx1zvzsqb4lc28scpiz45anmgf4mmsdyc2jyl9nbcbr99448c4` to the 64 bit version `sha256-hCFCUsqLLZuol4L5pmsl7lWrCvnxMo0Eo2Rh/fcPvaM=`
> 
> You can use `nix hash to-base64 --type sha256 $32_BIT_HASH` to convert to a 64 bit hash

Thanks for the tip! I just copied the hash from the output of `nix-prefetch-url` instead of the usual `fakeHash`approach.
The checksum is the correct 64 bit one now.
