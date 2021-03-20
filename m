From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/60] Update Haskell package set to Stackage Nightly 2021-03-21 (plus other fixes)
Date: Sat, 20 Mar 2021 13:08:05 +0000
Message-ID: <116965.c803316004@nixpkgs.nixlore.dev>
In-Reply-To: <116965@nixpkgs.nixlore.dev>
References: <116965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116965#issuecomment-803316004
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally we patch things (especially easy ones) upstream. 

`optparse-applicative` downgrade sounds evil to me, there are packages that handled that before it landed in stackage nightly so I would rather deal with the fallout of the remaining few broken (similar to `base16-bytestring` = 1). Also some like `nix-diff` were not affected by the API changes and needed just a version bump.
