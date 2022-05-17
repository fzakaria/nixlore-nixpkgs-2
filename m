From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vim add checks
Date: Tue, 17 May 2022 02:21:24 +0000
Message-ID: <173312.rc874299384@nixpkgs.nixlore.dev>
In-Reply-To: <173312.patch.a2d4d474c21a@nixpkgs.nixlore.dev>
References: <173312@nixpkgs.nixlore.dev> <173312.patch.a2d4d474c21a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173312#discussion_r874299384
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -2143,7 +2143,7 @@ final: prev:
>      meta.homepage = "https://github.com/nvim-lua/diagnostic-nvim/";
>    };
>  
> -  diffview-nvim = buildVimPluginFrom2Nix {

how does the update logic know vim vs neovim?
