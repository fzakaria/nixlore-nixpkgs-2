From: "siph" <siph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protofetch: init at 0.0.28
Date: Wed, 19 Jul 2023 20:48:37 +0000
Message-ID: <243792.c1642735028@nixpkgs.nixlore.dev>
In-Reply-To: <243792@nixpkgs.nixlore.dev>
References: <243792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243792#issuecomment-1642735028
X-GitHub-Login: siph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build this and generate a lockfile, but when I build this derivation with [`nix-init`](https://github.com/nix-community/nix-init) it adds `zlib` as a dependency and also adds `OPENSSL_NO_VENDOR = true` to the environment.
