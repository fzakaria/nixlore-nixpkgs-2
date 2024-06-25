From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Musl as default instead of glibc
Date: Tue, 25 Jun 2024 17:53:16 +0000
Message-ID: <90147.c2189616731@nixpkgs.nixlore.dev>
In-Reply-To: <90147@nixpkgs.nixlore.dev>
References: <90147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90147#issuecomment-2189616731
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsMusl` is part of Nixpkgs proper, like `pkgsStatic` and `pkgsCross.*`. You could set [`nixpkgs.hostPlatform`](https://search.nixos.org/options?channel=24.05&show=nixpkgs.hostPlatform) to `lib.systems.examples.musl64` to use it system-wide.
