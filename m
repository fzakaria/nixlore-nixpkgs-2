From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zinit: 2.3 -> 3.7
Date: Sat, 30 Jan 2021 11:37:07 +0000
Message-ID: <111295.rc567235136@nixpkgs.nixlore.dev>
In-Reply-To: <111295.patch.a98090337f7c@nixpkgs.nixlore.dev>
References: <111295@nixpkgs.nixlore.dev> <111295.patch.a98090337f7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111295#discussion_r567235136
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9184,7 +9184,7 @@ in
>  
>    zplug = callPackage ../shells/zsh/zplug { };
>  
> -  zplugin = callPackage ../shells/zsh/zplugin {} ;
> +  zinit = callPackage ../shells/zsh/zinit {} ;

You did a typo when renaming the file `../shells/zsh/ziinit` instead of `../shells/zsh/zinit`
