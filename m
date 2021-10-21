From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovide: only enable wayland on linux
Date: Thu, 21 Oct 2021 17:42:28 +0000
Message-ID: <142488.rc733912506@nixpkgs.nixlore.dev>
In-Reply-To: <142488.patch.abe0a8608b3d@nixpkgs.nixlore.dev>
References: <142488@nixpkgs.nixlore.dev> <142488.patch.abe0a8608b3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142488#discussion_r733912506
X-GitHub-Login: SuperSandro2000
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

```suggestion
```
Why do we need this? This package only support linux anyway.
