From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eza: create exa compatiblity symlink
Date: Mon, 11 Sep 2023 19:05:29 +0000
Message-ID: <254600.rc1321965051@nixpkgs.nixlore.dev>
In-Reply-To: <254600.patch.82528feb691f@nixpkgs.nixlore.dev>
References: <254600@nixpkgs.nixlore.dev> <254600.patch.82528feb691f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254600#discussion_r1321965051
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/eza/default.nix b/pkgs/tools/misc/eza/default.nix
> @@ -10,8 +10,12 @@
>  , Security
>  , libiconv
>  , installShellFiles
> +, exaAlias ? true
>  }:
>  
> +# once eza upstream gets support for setting up a compatibilty symlink for exa, we should change

Probably best to put this comment above the option?
