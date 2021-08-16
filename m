From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.readline: fix Setup.hs to work with Cabal 3
Date: Mon, 16 Aug 2021 08:21:39 +0000
Message-ID: <134295.r730447059@nixpkgs.nixlore.dev>
In-Reply-To: <134295@nixpkgs.nixlore.dev>
References: <134295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134295#pullrequestreview-730447059
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

lgtm, might be worth shooting an email to libraries@haskell.org perhaps?

I think the patch is fine, but just out of curiosity did you try adding the call to `./configure` at the nix level? (I guess there might be other behavior of `autoconfUserHooks` depended on)

Reviewed-by: expipiplus1 <expipiplus1@users.noreply.github.com>
