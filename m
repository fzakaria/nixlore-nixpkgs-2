From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcHEAD: 8.11.20200505 -> 8.11.20200731
Date: Fri, 31 Jul 2020 21:27:36 +0000
Message-ID: <94321.c667371060@nixpkgs.nixlore.dev>
In-Reply-To: <94321@nixpkgs.nixlore.dev>
References: <94321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94321#issuecomment-667371060
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @utdemir Could you rebase this on the `haskell-updates` branch?
> 
> Oh, and it looks like the `grahamcofborg-eval` check is failing. It appears to be related to this PR?

Done, and yes, it was related to this PR, I just fixed it; thanks!
 
> Also, after rebasing, could you try to get ofborg to build some of these packages for you? I'd like to see that it actually is building successfully.

I do not think ofborg trusts me enough to do that, and even if it did I do not know if we should make it compile two GHC's, might be a bit heavy. If that is fine, someone with enough permissions can run:

@grahamcofborg build haskell.compiler.ghcHEAD haskell.compiler.native-bignum.ghcHEAD
