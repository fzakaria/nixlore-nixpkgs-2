From: "npavlinek" <npavlinek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.pam: fix build
Date: Thu, 29 Apr 2021 04:01:34 +0000
Message-ID: <121049.c828924234@nixpkgs.nixlore.dev>
In-Reply-To: <121049@nixpkgs.nixlore.dev>
References: <121049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121049#issuecomment-828924234
X-GitHub-Login: npavlinek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's just `pam`:

```
    extra-libraries: pam
```

In `cabal2nix`, I'm assuming it needs to be added to `libNixName` in `src/Distribution/Nixpkgs/Haskell/FromCabal/Name.hs`?
