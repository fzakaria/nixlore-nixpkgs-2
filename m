From: "thielema" <thielema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskellPackages.patch-image
Date: Tue, 22 Aug 2023 22:23:24 +0000
Message-ID: <250836.c1689005982@nixpkgs.nixlore.dev>
In-Reply-To: <250836@nixpkgs.nixlore.dev>
References: <250836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250836#issuecomment-1689005982
X-GitHub-Login: thielema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those packages depend on LLVM-13 and this is not supported in Stackage.
