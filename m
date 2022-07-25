From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.hare-vim: init at 2022-07-02
Date: Mon, 25 Jul 2022 09:27:08 +0000
Message-ID: <181246.rc928658997@nixpkgs.nixlore.dev>
In-Reply-To: <181246.patch.bfb4f73e5572@nixpkgs.nixlore.dev>
References: <181246@nixpkgs.nixlore.dev> <181246.patch.bfb4f73e5572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181246#discussion_r928658997
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -3346,6 +3346,18 @@ final: prev:
>      meta.homepage = "https://github.com/junegunn/gv.vim/";
>    };
>  
> +  hare-vim = buildVimPluginFrom2Nix {
> +    pname = "hare.vim";
> +    version = "2022-07-02";
> +    src = fetchFromSourceHut {

Almost there, you've missed this part :)
```suggestion
    src = fetchFromSourcehut {
```
My initial suggestion had the _H_ capitalized, sorry.
