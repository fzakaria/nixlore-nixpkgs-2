From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] resholve: 0.6.0 -> 0.6.6, add resholveScript* fns
Date: Sun, 26 Sep 2021 06:44:38 +0000
Message-ID: <139253.rc716152493@nixpkgs.nixlore.dev>
In-Reply-To: <139253.patch.777b821d3835@nixpkgs.nixlore.dev>
References: <139253@nixpkgs.nixlore.dev> <139253.patch.777b821d3835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139253#discussion_r716152493
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/README.md b/pkgs/development/misc/resholve/README.md
> @@ -135,31 +161,32 @@ from the manpage, and the Nix equivalents:
> [...]
>  
> -# --keep 'which:git;ls .:$HOME $LS:exa /etc/bashrc ~/.bashrc'
> +# --keep 'source:$HOME /etc/bashrc ~/.bashrc'
>  keep = {
> -  which = [ "git" "ls" ];
> -  "." = [ "$HOME" ];
> +  source = [ "$HOME" ];
>    "$LS" = [ "exa" ];

did you mean to remove that line as well ?
