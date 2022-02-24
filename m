From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages.ghc: 8.10.7 -> 9.0.2
Date: Thu, 24 Feb 2022 13:57:33 +0000
Message-ID: <160733.c1049885978@nixpkgs.nixlore.dev>
In-Reply-To: <160733@nixpkgs.nixlore.dev>
References: <160733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160733#issuecomment-1049885978
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave a quick look at the **static** packages and the situation seems more or less unchanged.
The only problem I see is QuickCheck is now failing with the same error reported [here](https://github.com/NixOS/nixpkgs/issues/124284), namely:
```
attempting to use module ‘<module-name>’ (<module-path>) is not loaded
```
Still no idea what this means. I tried with enabling the static RTS in GHC but it still fails with the same error, so TemplateHaskell is probably unrelated.
