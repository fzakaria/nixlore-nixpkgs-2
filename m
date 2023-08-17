From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.paddleocr: init
Date: Thu, 17 Aug 2023 09:54:37 +0000
Message-ID: <249297.c1681989372@nixpkgs.nixlore.dev>
In-Reply-To: <249297@nixpkgs.nixlore.dev>
References: <249297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249297#issuecomment-1681989372
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@natsukium okay so it seems I got it to build. I removed the `autoPatchElfHook` and I'm now "manually" patching the elf with a custom rpath that includes the cuda stuff:

https://github.com/Avaq/nixpkgs/compare/Avaq:453b604...Avaq:e8036dd#diff-de631edbfed93fe69bacf62a882c5f859ff7552d63a00171efd0ee4207e9871cR58-R65

I'll be testing this on a gpu machine later. Meanwhile, the non-cuda version seems fine.
