From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: add nixosTests zsh-history & oh-my-zsh to passthru.tests
Date: Thu, 21 Sep 2023 06:48:56 +0000
Message-ID: <171060.rc1332555419@nixpkgs.nixlore.dev>
In-Reply-To: <171060.patch.eed39222af7a@nixpkgs.nixlore.dev>
References: <171060@nixpkgs.nixlore.dev> <171060.patch.eed39222af7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171060#discussion_r1332555419
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/default.nix b/pkgs/shells/zsh/default.nix
> @@ -10,7 +10,10 @@
>  , texinfo
>  , ncurses
>  , pcre
> -, buildPackages }:
> +, buildPackages
> +

Superfluous newline?
