From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] update.py: updater vim updater
Date: Tue, 05 Apr 2022 15:52:56 +0000
Message-ID: <166941.rc842969753@nixpkgs.nixlore.dev>
In-Reply-To: <166941.patch.d525753eacb4@nixpkgs.nixlore.dev>
References: <166941@nixpkgs.nixlore.dev> <166941.patch.d525753eacb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166941#discussion_r842969753
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -987,18 +1372,6 @@ final: prev:
>      meta.homepage = "https://github.com/iamcco/coc-tailwindcss/";
>    };
>  
> -  coc-nvim = buildVimPluginFrom2Nix {

What? `coc-nvim` got renamed to [`release` below](https://github.com/NixOS/nixpkgs/pull/166941/files#diff-54bef7a6c9c5497e77086f7935fbfe5c45e285f36f12f15b7044f42430e8e3ebR12123)? This seems to have broken everyone's usage of `coc-nvim` plugin
