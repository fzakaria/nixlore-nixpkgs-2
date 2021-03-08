From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmopolitan: init at 0.3
Date: Mon, 08 Mar 2021 20:52:50 +0000
Message-ID: <114628.c793068705@nixpkgs.nixlore.dev>
In-Reply-To: <114628@nixpkgs.nixlore.dev>
References: <114628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114628#issuecomment-793068705
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My current understanding is that Cosmopolitan needs a compiler that *targets* x86_64-linux to operate. (see [this article](https://justine.lol/cosmopolitan/windows-compiling.html) about Windows) So maybe we can use one of our cross compilers? Can someone on Darwin check out my branch at https://github.com/lourkeur/nixpkgs/tree/crossmopolitan? @tomberek if that fails probably remove it from `meta.platforms` for now.

Maybe at some point Cosmopolitan will become self-hosting, but atm we have to work within these parameters.
