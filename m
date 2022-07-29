From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: cabal2json
Date: Fri, 29 Jul 2022 11:17:48 +0000
Message-ID: <181242.c1199161575@nixpkgs.nixlore.dev>
In-Reply-To: <181242@nixpkgs.nixlore.dev>
References: <181242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181242#issuecomment-1199161575
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just tried to compile cabal2json and got:
> 
> ```
> sydtest> Warning:
> sydtest>     This package indirectly depends on multiple versions of the same package. This is very likely to cause a compile failure.
> sydtest>       package safe-coloured-text-terminfo (safe-coloured-text-terminfo-0.0.0.0-AJUJKQbAuX7Hi4IJu2ZUm4) requires safe-coloured-text-0.1.0.0-1oKuyjwaSBzMmogYiTwIJ
> sydtest>       package sydtest (sydtest-0.11.0.0) requires safe-coloured-text-0.2.0.1-Cm2NciAxHdy6PGojf331dq
> sydtest>       package sydtest (sydtest-0.11.0.0) requires safe-coloured-text-0.2.0.1-Cm2NciAxHdy6PGojf331dq
> sydtest>       package sydtest (sydtest-0.11.0.0) requires safe-coloured-text-0.2.0.1-Cm2NciAxHdy6PGojf331dq
> sydtest>       package autodocodec-yaml (autodocodec-yaml-0.2.0.0-CBBlKbKu9eGKMuhas9c9H) requires safe-coloured-text-0.2.0.1-Cm2NciAxHdy6PGojf331dq
> ```

This PR fixes the package only for ghc 8.10.x.
