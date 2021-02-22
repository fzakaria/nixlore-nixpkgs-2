From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fix idris with megaparsec override
Date: Mon, 22 Feb 2021 22:34:10 +0000
Message-ID: <114005.c783724807@nixpkgs.nixlore.dev>
In-Reply-To: <114005@nixpkgs.nixlore.dev>
References: <114005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114005#issuecomment-783724807
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like on `master` `idris` has been adapted to `megaparsec` 9: <https://github.com/idris-lang/Idris-dev/commit/6ea9bc913877d765048d7cdb7fc5aec60b196fac>

I'd be in favor of adding this patch as well instead of having an old version of `megaparsec` just for `idris` in `haskellPackages`.
