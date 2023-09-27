From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimUtils: buildVimPluginFrom2Nix renamed to buildVimPlugin
Date: Wed, 27 Sep 2023 16:45:06 +0000
Message-ID: <257487.rc1338910778@nixpkgs.nixlore.dev>
In-Reply-To: <257487.rc1338777847@nixpkgs.nixlore.dev>
References: <257487@nixpkgs.nixlore.dev> <257487.rc1338777847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257487#discussion_r1338910778
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix b/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix
> @@ -16,8 +16,8 @@ rec {
>      , namePrefix ? "vimplugin-"
>      , src
>      , unpackPhase ? ""
> -    , configurePhase ? ""
> -    , buildPhase ? ""
> +    , configurePhase ? ":"
> +    , buildPhase ? ":"

ooh good to know, then keeping this as `:` sounds good to me
