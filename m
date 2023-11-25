From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flake: set up NIX_PATH and system flake registry automatically
Date: Sat, 25 Nov 2023 00:31:17 +0000
Message-ID: <254405.c1826167294@nixpkgs.nixlore.dev>
In-Reply-To: <254405@nixpkgs.nixlore.dev>
References: <254405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254405#issuecomment-1826167294
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually think this *decreases* entropy around what `nixpkgs` is. I've had to explain to multiple people recently that (and why) `github:NixOS/nixpkgs` in their system flake input, `nixpkgs` in CLI commands, and `<nixpkgs>` can all be different versions.
