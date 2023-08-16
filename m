From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.paddleocr: init
Date: Wed, 16 Aug 2023 12:11:38 +0000
Message-ID: <249297.c1680490034@nixpkgs.nixlore.dev>
In-Reply-To: <249297@nixpkgs.nixlore.dev>
References: <249297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249297#issuecomment-1680490034
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada I pushed another commit for adding aarch64-darwin support to the paddlepaddle package: https://github.com/NixOS/nixpkgs/pull/249297/commits/1d50f8602a9f5f46d23f9c4c1b139062fb6202f4

This works insofar that it allows my colleague on their m1 mac to install the package via Nix now. I'm not totally sure about the approach, and in particular the optional inclusion of the `autoPatchElfHook`. What do you think?
