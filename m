From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.iproute 1.7.12 fails to pass the tests
Date: Sat, 27 May 2023 08:24:31 +0000
Message-ID: <231216.c1565267861@nixpkgs.nixlore.dev>
In-Reply-To: <231216@nixpkgs.nixlore.dev>
References: <231216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231216#issuecomment-1565267861
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Matrix @RaitoBezarius also mentioned that @roberth started a thread on the kernel mailing list about potentially reverting the underlying cause: https://lore.kernel.org/lkml/190c5b1b-df67-eb54-1559-706ed4e5719a@hercules-ci.com/

In the meantime, GHC-9.2.8 has been released which works around the bug:

- https://github.com/NixOS/nixpkgs/pull/234377
- https://discourse.haskell.org/t/ghc-9-2-8-is-now-available/6328
