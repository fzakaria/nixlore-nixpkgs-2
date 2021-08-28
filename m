From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghc: enable build on aarch64-darwin (aka Apple Silicon)
Date: Sat, 28 Aug 2021 10:55:53 +0000
Message-ID: <135345.c907609544@nixpkgs.nixlore.dev>
In-Reply-To: <135345@nixpkgs.nixlore.dev>
References: <135345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135345#issuecomment-907609544
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @thefloweringash for spotting that.

I've tested the current changes and ghc compiles. Once ofborg confirms it no longer rebuilds all packages for darwin I will merge this as it improves ghc situation for aarch64-darwin while staging/haskell-updates don't yet build that platform.
