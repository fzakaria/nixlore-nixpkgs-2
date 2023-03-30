From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages not deterministic
Date: Thu, 30 Mar 2023 07:21:12 +0000
Message-ID: <151347.c1489818246@nixpkgs.nixlore.dev>
In-Reply-To: <151347@nixpkgs.nixlore.dev>
References: <151347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151347#issuecomment-1489818246
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That seems to be fixed in ghc 9.4.1

What do you mean by 'that'? https://gitlab.haskell.org/ghc/ghc/-/issues/12935 is still open, and the first package I tried, `haskell.packages.ghc94.pem`, still isn't reproducible.

> Seems like people get decent results with `-j1`, but I'm afraid that the performance hit is not worth it.

Yeah, that seems like a bit of a sledgehammer. It's interesting to note that *some* Haskell packages appear to be reproducible.
