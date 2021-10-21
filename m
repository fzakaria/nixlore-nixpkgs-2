From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovide: only enable wayland on linux
Date: Thu, 21 Oct 2021 17:49:37 +0000
Message-ID: <142488.rc733917310@nixpkgs.nixlore.dev>
In-Reply-To: <142488.rc733910787@nixpkgs.nixlore.dev>
References: <142488@nixpkgs.nixlore.dev> <142488.rc733910787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142488#discussion_r733917310
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/neovide/default.nix b/pkgs/applications/editors/neovim/neovide/default.nix
> @@ -96,9 +98,18 @@ rustPlatform.buildRustPackage rec {
>      }))
>    ];
>  
> +  libPath = lib.makeLibraryPath ([

thanks, done
