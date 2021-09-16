From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vimPlugins followup
Date: Thu, 16 Sep 2021 20:31:10 +0000
Message-ID: <137885.rc710453044@nixpkgs.nixlore.dev>
In-Reply-To: <137885.rc710363163@nixpkgs.nixlore.dev>
References: <137885@nixpkgs.nixlore.dev> <137885.rc710363163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137885#discussion_r710453044
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/vim-utils.nix b/pkgs/misc/vim-plugins/vim-utils.nix
> @@ -187,8 +187,10 @@ let
>  
>    rtpPath = ".";
>  
> -  nativeImpl = packages:
> -  (let
> +  /* Generates a packpath folder as expected by vim
> +  */

done
