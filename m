From: "sloane-shark" <sloane-shark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add cabal-paths patch for ghc 9.2.x
Date: Tue, 02 Aug 2022 03:29:11 +0000
Message-ID: <184041.c1201973795@nixpkgs.nixlore.dev>
In-Reply-To: <184041@nixpkgs.nixlore.dev>
References: <184041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184041#issuecomment-1201973795
X-GitHub-Login: sloane-shark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This patch](https://gist.github.com/matthewess/57488eb9ef28f95700b38869c4a64284) didn't seem to work correctly, trying to build `.#jacinda` failed with the original error instead of reporting regex-rure broken. Is the GHC configuration overriding the darwin configuration?
