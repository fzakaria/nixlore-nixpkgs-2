From: "hitsmaxft" <hitsmaxft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antidote: init at 1.8.6
Date: Thu, 01 Jun 2023 15:57:26 +0000
Message-ID: <234462.rc1213369784@nixpkgs.nixlore.dev>
In-Reply-To: <234462.rc1212303795@nixpkgs.nixlore.dev>
References: <234462@nixpkgs.nixlore.dev> <234462.rc1212303795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234462#discussion_r1213369784
X-GitHub-Login: hitsmaxft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14305,6 +14305,8 @@ with pkgs;
>  
>    zplug = callPackage ../shells/zsh/zplug { };
>  
> +  antidote = callPackage ../shells/zsh/antidote { };

move it to the position with  antigen and antibody
