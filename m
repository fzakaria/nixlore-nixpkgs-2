From: "MaxHearnden" <MaxHearnden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.compiler.ghcjs fails to build on macOS
Date: Wed, 19 Apr 2023 16:05:38 +0000
Message-ID: <207527.c1514994323@nixpkgs.nixlore.dev>
In-Reply-To: <207527@nixpkgs.nixlore.dev>
References: <207527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207527#issuecomment-1514994323
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was present in 22.05, to reproduce use
`nix build --rebuild github:NixOS/nixpkgs/22.05#legacyPackages.aarch64-darwin.haskellPackages.http2`
