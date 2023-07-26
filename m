From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-unwrapped: fix cross
Date: Wed, 26 Jul 2023 03:53:18 +0000
Message-ID: <244252.c1650938115@nixpkgs.nixlore.dev>
In-Reply-To: <244252@nixpkgs.nixlore.dev>
References: <244252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244252#issuecomment-1650938115
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am a bit surprised neovim was not cross compiling before considering the popularity of the package. Is this ready ? if yes, I would try sthg like `nix-build -A pkgsCross.aarch64-android.neovim ` and merge

`pkgsCross.aarch64-multiplatform.neovim-unwrapped` builds 
`pkgsCross.aarch64-multiplatform.neovim` does not yet, but that's for a separate PRs. Starting with https://github.com/NixOS/nixpkgs/pull/245477
