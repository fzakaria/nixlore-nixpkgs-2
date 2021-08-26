From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Compiller mismatch, bootstrap is leaking into stdenv
Date: Thu, 26 Aug 2021 18:43:09 +0000
Message-ID: <123467.c906652749@nixpkgs.nixlore.dev>
In-Reply-To: <123467@nixpkgs.nixlore.dev>
References: <123467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123467#issuecomment-906652749
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/132343 I hope could help with these sorts of things. We will have much more control over how the GCC runtime libs are bootstrapped, so wee can rebuild libraries if need be without rebuilding the compiler itself.
