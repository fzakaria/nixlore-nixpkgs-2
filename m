From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.paddleocr: init
Date: Wed, 16 Aug 2023 14:41:44 +0000
Message-ID: <249297.c1680747962@nixpkgs.nixlore.dev>
In-Reply-To: <249297@nixpkgs.nixlore.dev>
References: <249297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249297#issuecomment-1680747962
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ofborg eval will fail unless you also add the aarch64-linux portion for the binary hashes.
You can use `nix-prefetch` to compute the hash for that platform by giving it that specific url
