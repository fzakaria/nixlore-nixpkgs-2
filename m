From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perl: fix modules for compatibility with miniperl
Date: Tue, 27 Jun 2023 17:25:49 +0000
Message-ID: <225640.c1609939483@nixpkgs.nixlore.dev>
In-Reply-To: <225640@nixpkgs.nixlore.dev>
References: <225640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225640#issuecomment-1609939483
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried it on recent nixos-23.05 branch (with minimal required change -- one file renamed), it works and even allow me to build `nix-build -A pkgsCross.aarch64-multiplatform.xdg-utils`
