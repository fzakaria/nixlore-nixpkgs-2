From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/60] haskellPackages: update stackage and hackage
Date: Sat, 30 Sep 2023 13:28:46 +0000
Message-ID: <255037.c1741767225@nixpkgs.nixlore.dev>
In-Reply-To: <255037@nixpkgs.nixlore.dev>
References: <255037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255037#issuecomment-1741767225
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now when building `ormolu` with GHC 9.6.3 on M1 darwin I get this error:

```
error: cycle detected in build of '/nix/store/096ymc2jnlagp1sg1ha8xnrxxb93dkm7-ormolu-0.7.2.0.drv' in the references of output 'bin' from output 'out'
```

It looks like this was previously solved for GHC versions before 9.6 using a custom cabal patch here: https://github.com/NixOS/nixpkgs/pull/248209

Could patch be added to the GHC 9.6.3 release as well?
