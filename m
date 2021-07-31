From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Refactor GHC expressions
Date: Sat, 31 Jul 2021 18:49:38 +0000
Message-ID: <123599.c890389437@nixpkgs.nixlore.dev>
In-Reply-To: <123599@nixpkgs.nixlore.dev>
References: <123599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123599#issuecomment-890389437
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hsyl20 and I are making changes upstream to GHC such that we can build the compiler itself and all the libraries separately like we do for LLVM.

My plan is to basically let the status quo limp long until that's done (by 2022 I hope?!) And then rewire using that. I think cabal2nix will be be able to do 95% of the compiler itself, and the only thing that will be more manual is the RTS and settings file.
