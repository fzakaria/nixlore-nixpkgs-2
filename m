From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-qt: add qtsvg depedency
Date: Wed, 25 Aug 2021 16:51:17 +0000
Message-ID: <135683.rc695935941@nixpkgs.nixlore.dev>
In-Reply-To: <135683.patch.57f42bc41a4a@nixpkgs.nixlore.dev>
References: <135683@nixpkgs.nixlore.dev> <135683.patch.57f42bc41a4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135683#discussion_r695935941
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/neovim-qt.nix b/pkgs/applications/editors/neovim/neovim-qt.nix
> @@ -19,7 +19,8 @@ mkDerivation rec {
>  
>    buildInputs = [
>      neovim.unwrapped # only used to generate help tags at build time
> -    qtbase
> +    qt5.qtbase
> +    qt5.qtsvg

```suggestion
    qtbase
    qtsvg
```
