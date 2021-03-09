From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-qt-unwrapped: init at 2.16.1
Date: Tue, 09 Mar 2021 18:32:53 +0000
Message-ID: <115356.rc590619493@nixpkgs.nixlore.dev>
In-Reply-To: <115356.rc589080995@nixpkgs.nixlore.dev>
References: <115356@nixpkgs.nixlore.dev> <115356.rc589080995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115356#discussion_r590619493
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25739,6 +25739,7 @@ in
>    neovimUtils = callPackage ../applications/editors/neovim/utils.nix { };
>    neovim = wrapNeovim neovim-unwrapped { };
>  
> +  neovim-qt-unwrapped = libsForQt5.callPackage ../applications/editors/neovim/neovim-qt.nix { };

I find "neovim-qt" clearer since that's the actual name of the program, we can imagine several qt neovim GUIs.
