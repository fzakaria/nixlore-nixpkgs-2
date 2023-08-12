From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Vim plugins
Date: Sat, 12 Aug 2023 20:30:44 +0000
Message-ID: <248762.rc1292480344@nixpkgs.nixlore.dev>
In-Reply-To: <248762.patch.28b79ea664ba@nixpkgs.nixlore.dev>
References: <248762@nixpkgs.nixlore.dev> <248762.patch.28b79ea664ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248762#discussion_r1292480344
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
> @@ -1002,6 +1017,7 @@ https://github.com/tikhomirov/vim-glsl/,,
>  https://github.com/jamessan/vim-gnupg/,,
>  https://github.com/fatih/vim-go/,,
>  https://github.com/rhysd/vim-grammarous/,,
> +https://github.com/bytesnake/vim-graphical-preview/,HEAD,

since this uses rust, it likely won't work without an override. you can take a look at `sg-nvim` or `vim-clap` for inspiration

to test it, you need to run the update script again due to #232078
