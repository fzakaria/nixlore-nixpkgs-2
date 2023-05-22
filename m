From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable Rust (rust-for-linux) in kernel builds (pkgs.linuxKernel.manualConfig)
Date: Mon, 22 May 2023 09:33:51 +0000
Message-ID: <232861.c1556882930@nixpkgs.nixlore.dev>
In-Reply-To: <232861@nixpkgs.nixlore.dev>
References: <232861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232861#issuecomment-1556882930
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I mean that the expression in manual-config.nix should add the Rust dependencies itself, like it already does for every other dependency of the kernel.
