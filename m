From: "cocreature" <cocreature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Switch GHC 9.0.2 and GHC 9.2.1 to bignum-native
Date: Wed, 26 Jan 2022 13:38:22 +0000
Message-ID: <156835.c1022205260@nixpkgs.nixlore.dev>
In-Reply-To: <156835@nixpkgs.nixlore.dev>
References: <156835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156835#issuecomment-1022205260
X-GitHub-Login: cocreature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point yeah apparently it is a compat library and it is expected. So it seems to work correctly for my ghc 902 package as well (as in I checked that binaries don’t link against gmp).
