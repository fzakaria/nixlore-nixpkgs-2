From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.lapack: re-enabled
Date: Wed, 17 Nov 2021 11:19:36 +0000
Message-ID: <146231.c971480197@nixpkgs.nixlore.dev>
In-Reply-To: <146231@nixpkgs.nixlore.dev>
References: <146231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146231#issuecomment-971480197
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds for me.

Can you please rebase this into one commit?

And can you maybe also run `maintainers/scripts/haskell/regenerate-hackage-packages.sh` as part of the commit? (Not mandatory, just a fyi).

If you want to be super thorough, since you seem to be caring about reverse dependencies here, you would run
```
maintainers/scripts/haskell/regenerate-hackage-packages.sh
maintainers/scripts/haskell/regenerate-transitive-broken-packages.sh
maintainers/scripts/haskell/regenerate-hackage-packages.sh
```

Hm, I pasted this out of our `mark-broken.sh` maybe we want to but it into its own script?
