From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jl: build failure due to ghc 9
Date: Wed, 18 May 2022 02:28:20 +0000
Message-ID: <168256.c1129501968@nixpkgs.nixlore.dev>
In-Reply-To: <168256@nixpkgs.nixlore.dev>
References: <168256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168256#issuecomment-1129501968
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR is now merged, and the package is now on Hackage for the first time. However, since it's not been added to Stackage Nightly yet, it won't make its way into `hackagePackages` for quite some time. I'll update the derivation to use the new version directly from Hackage.
