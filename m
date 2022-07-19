From: "dsp" <dsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: Use proper absolute path in haskell builds
Date: Tue, 19 Jul 2022 07:01:34 +0000
Message-ID: <182023.c1188675911@nixpkgs.nixlore.dev>
In-Reply-To: <182023@nixpkgs.nixlore.dev>
References: <182023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182023#issuecomment-1188675911
X-GitHub-Login: dsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout: https://github.com/facebookincubator/hsthrift/ and https://github.com/facebookincubator/glean require Cabal 3.6 but GHC 8 (they specifically restrict usage of base <4.15. I've tried building with cabal2nix but it fails since I cannot get use a cabal 3.6 and then underlying use a GHC 8 to compile with.
