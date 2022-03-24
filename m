From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vim wrapper improvements
Date: Thu, 24 Mar 2022 08:58:27 +0000
Message-ID: <164994.rc834066459@nixpkgs.nixlore.dev>
In-Reply-To: <164994.rc833940925@nixpkgs.nixlore.dev>
References: <164994@nixpkgs.nixlore.dev> <164994.rc833940925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164994#discussion_r834066459
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -28,6 +28,9 @@ vim_configurable.customize {
>  ```
>  
>  This configuration is used when Vim is invoked with the command specified as name, in this case `vim-with-plugins`.
> +You can also omit `name` to customize the system-wide Vim. See the

Right, I wasn't happy with that. I guess "Vim itself" is better
