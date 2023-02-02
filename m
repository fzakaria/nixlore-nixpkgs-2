From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agdsn-zsh-config: init at 0.6.0
Date: Thu, 02 Feb 2023 23:51:09 +0000
Message-ID: <213206.rc1095209673@nixpkgs.nixlore.dev>
In-Reply-To: <213206.patch.8236410735c8@nixpkgs.nixlore.dev>
References: <213206@nixpkgs.nixlore.dev> <213206.patch.8236410735c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213206#discussion_r1095209673
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13886,6 +13886,8 @@ with pkgs;
>  
>    grml-zsh-config = callPackage ../shells/zsh/grml-zsh-config { };
>  
> +  agdsn-zsh-config = callPackage ../shells/zsh/agdsn-zsh-config { };

It should be alphabetically ordered.
