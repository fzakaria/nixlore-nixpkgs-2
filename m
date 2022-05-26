From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oh-my-posh: init at 8.29.4
Date: Thu, 26 May 2022 03:13:37 +0000
Message-ID: <170641.rc882278780@nixpkgs.nixlore.dev>
In-Reply-To: <170641.rc882167290@nixpkgs.nixlore.dev>
References: <170641@nixpkgs.nixlore.dev> <170641.rc882167290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170641#discussion_r882278780
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/oh-my-posh/default.nix b/pkgs/tools/misc/oh-my-posh/default.nix
> @@ -0,0 +1,40 @@
> +{ lib
> +, fetchFromGitHub
> +, buildGoModule
> +, getThemes ? false

According to docs here: https://ohmyposh.dev/docs/installation/customize  
oh-my-posh can generate specific shell scripts from json format theme,  
source the generated scripts to get theme.

That theme folder is collection listing here: https://ohmyposh.dev/docs/themes
Access by using `${generated.oh-my-posh.src}/themes/kali.omp.json` is also same.  
But expose to $out allow us access from `~/.nix-profile`. :smile:
