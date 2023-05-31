From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antidote: init at 1.8.6
Date: Wed, 31 May 2023 20:57:22 +0000
Message-ID: <234462.rc1212303795@nixpkgs.nixlore.dev>
In-Reply-To: <234462.patch.ae9d6a042986@nixpkgs.nixlore.dev>
References: <234462@nixpkgs.nixlore.dev> <234462.patch.ae9d6a042986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234462#discussion_r1212303795
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14305,6 +14305,8 @@ with pkgs;
>  
>    zplug = callPackage ../shells/zsh/zplug { };
>  
> +  antidote = callPackage ../shells/zsh/antidote { };

This needs to be added at the right place. Even if this file is not sorted perfectly, adding `antidote` in the middle of two derivations starting with `z` is totally wrong.
