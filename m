From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/defaults: init
Date: Wed, 18 Nov 2020 01:48:23 +0000
Message-ID: <101127.rc525641817@nixpkgs.nixlore.dev>
In-Reply-To: <101127.rc525624707@nixpkgs.nixlore.dev>
References: <101127@nixpkgs.nixlore.dev> <101127.rc525624707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101127#discussion_r525641817
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
> @@ -34,7 +34,7 @@ in
>  
>      environment.variables = mkOption {
>        default = {};
> -      example = { EDITOR = "nvim"; VISUAL = "nvim"; };
> +      example = { MANWIDTH = "72"; POSIXLY_CORRECT = "yes"; };

I've already made this change locally, will push it in a while.
