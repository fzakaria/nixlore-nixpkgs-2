From: "megheaiulian" <megheaiulian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: onedark-vim: Error detected while processing package
Date: Mon, 24 Aug 2020 11:27:25 +0000
Message-ID: <96062.c679070796@nixpkgs.nixlore.dev>
In-Reply-To: <96062@nixpkgs.nixlore.dev>
References: <96062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96062#issuecomment-679070796
X-GitHub-Login: megheaiulian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The home-manager's neovim configuration is separate from nixpkgs/nixos as you can see at https://github.com/rycee/home-manager/blob/master/modules/programs/neovim.nix. Nixos/nixpkgs does not have a `programs.neovim`  option ?
