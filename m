From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: add wrapRc option
Date: Mon, 05 Jul 2021 21:51:05 +0000
Message-ID: <128827.rc664136506@nixpkgs.nixlore.dev>
In-Reply-To: <128827.patch.82d817e24fe6@nixpkgs.nixlore.dev>
References: <128827@nixpkgs.nixlore.dev> <128827.patch.82d817e24fe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128827#discussion_r664136506
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
> @@ -162,6 +163,7 @@ let
>          inherit withNodeJs withRuby viAlias vimAlias;
>          inherit configure;
>          inherit extraName;
> +        inherit wrapRc;

```suggestion
        inherit withNodeJs withRuby viAlias vimAlias configure extraName wrapRc;
```
