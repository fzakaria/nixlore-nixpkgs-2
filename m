From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] enable Multi-Gen LRU in the linux kernel config
Date: Mon, 19 Dec 2022 09:46:28 +0000
Message-ID: <205269.c1357370994@nixpkgs.nixlore.dev>
In-Reply-To: <205269@nixpkgs.nixlore.dev>
References: <205269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205269#issuecomment-1357370994
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is already enabled in the xanmod [kernel](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/xanmod-kernels.nix#L36), considering that this is enabling lru for every kernel >= 6.1 it should be disabled for xanmod   [mainVariant](https://github.com/NixOS/nixpkgs/blob/0a95411b713688133b0227363fce49de48f32313/pkgs/os-specific/linux/kernel/xanmod-kernels.nix#L11) and enabled explicity only for [ltsvariant](https://github.com/NixOS/nixpkgs/blob/0a95411b713688133b0227363fce49de48f32313/pkgs/os-specific/linux/kernel/xanmod-kernels.nix#L11)
