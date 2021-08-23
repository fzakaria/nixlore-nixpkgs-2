From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghc: enable build on aarch64-darwin (aka Apple Silicon)
Date: Mon, 23 Aug 2021 08:58:41 +0000
Message-ID: <135345.c903574956@nixpkgs.nixlore.dev>
In-Reply-To: <135345@nixpkgs.nixlore.dev>
References: <135345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135345#issuecomment-903574956
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> upstream [isn't really happy](https://mail.haskell.org/pipermail/glasgow-haskell-users/2021-August/027037.html) with the latest GHC releases

I see. I guess we should wait for 8.10.7 and introduce ghc8107Binary instead (as the latest of 8.10.x series).

Whether to use `ghc8107Binary` for everything or just for aarch64-darwin is another question. I'll leave the decision up to the Haskell maintainers and update this PR accordingly.
