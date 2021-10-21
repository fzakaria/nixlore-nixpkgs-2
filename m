From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovide: only enable wayland on linux
Date: Thu, 21 Oct 2021 17:46:45 +0000
Message-ID: <142488.rc733915383@nixpkgs.nixlore.dev>
In-Reply-To: <142488.rc733912506@nixpkgs.nixlore.dev>
References: <142488@nixpkgs.nixlore.dev> <142488.rc733912506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142488#discussion_r733915383
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/neovide/default.nix b/pkgs/applications/editors/neovim/neovide/default.nix
> @@ -17,6 +17,8 @@
>  , makeFontsConf
>  , libglvnd
>  , libxkbcommon
> +, stdenv
> +, enableWayland ? stdenv.isLinux

https://github.com/NixOS/nixpkgs/issues/141788 but i did not notice the platforms was linux only.

i searched the neovide repo and found that it should work on macos so i'll try to get that wroking
