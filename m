From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.packages.ghc865.base-noprelude is broken (breaks pandoc on ghc865)
Date: Thu, 19 Nov 2020 03:48:42 +0000
Message-ID: <95970.c730111102@nixpkgs.nixlore.dev>
In-Reply-To: <95970@nixpkgs.nixlore.dev>
References: <95970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95970#issuecomment-730111102
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout yeah, the update on that is we migrated to GHC8.8, with some suffering from Pandoc changes, and are holding back the ghcjs components to nixos-20.03 [which we intend on moving forward but haven't had time] :)

so it's all good on our end.
