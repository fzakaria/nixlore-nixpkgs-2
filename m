From: "foolnotion" <foolnotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: keyd - "A key remapping daemon for linux"
Date: Sat, 18 Sep 2021 13:57:50 +0000
Message-ID: <132474.c922280274@nixpkgs.nixlore.dev>
In-Reply-To: <132474@nixpkgs.nixlore.dev>
References: <132474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132474#issuecomment-922280274
X-GitHub-Login: foolnotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dit7ya I am actually not sure about the proper "nix" way to package this, as nix does not strictly adhere to the FHS standard, but I thought it'd be nice to be able to configure the path. It seems more logical to me to keep the config files under `/home/$USER/.config/keyd` rather than system-wide in `/etc`. I had made an [issue](https://github.com/rvaiya/keyd/issues/18) upstream so the paths are configurable at build time but not at runtime.
