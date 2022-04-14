From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some plugins for haskell-language-server 8.10.7 are missing
Date: Thu, 14 Apr 2022 12:50:08 +0000
Message-ID: <168064.c1099152316@nixpkgs.nixlore.dev>
In-Reply-To: <168064@nixpkgs.nixlore.dev>
References: <168064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168064#issuecomment-1099152316
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stylish-haskell and brittany are tougher nuts to crack, sorry.

An old enough brittany for ghc 8.10 needs aeson < 2.0 which is a major undertaking to get done.
For stylish-haskell we need to find an older version and a compatible old ghc-lib to get it to work with the old Cabal we use on ghc 8.10 …
