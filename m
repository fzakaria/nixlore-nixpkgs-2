From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages.compiler-rt missing many libs on i686
Date: Thu, 15 Jul 2021 20:05:57 +0000
Message-ID: <97688.c880978628@nixpkgs.nixlore.dev>
In-Reply-To: <97688@nixpkgs.nixlore.dev>
References: <97688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97688#issuecomment-880978628
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We made `compiler-rt-libc` and  `compiler-rt-no-libc` to try to disentangle the bootstrapping vs extra goodies use-cases, but I see in addition to turning things off for the latter, we might to force them on for the former.
