From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.gi-adwaita build stuck
Date: Mon, 20 Jan 2025 22:39:43 +0000
Message-ID: <164686.c2603317996@nixpkgs.nixlore.dev>
In-Reply-To: <164686@nixpkgs.nixlore.dev>
References: <164686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164686#issuecomment-2603317996
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds for me in current [`haskell-updates`](https://github.com/NixOS/nixpkgs/commit/082968c085a74f3bfdade3fb6553155d22dd4767)
```
$ git rev-parse HEAD
082968c085a74f3bfdade3fb6553155d22dd4767

$ nix-build -A haskellPackages.gi-adwaita
/nix/store/ngvm2xqkrj98xpljnj6r1sz44dwrbmva-gi-adwaita-1.0.8
```
