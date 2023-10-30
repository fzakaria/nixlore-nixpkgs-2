From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update vim-plugin-names: lsp-zero.vim uses the HEAD branch, not main
Date: Mon, 30 Oct 2023 19:25:35 +0000
Message-ID: <257155.rc1376709169@nixpkgs.nixlore.dev>
In-Reply-To: <257155.patch.0bea9ca8e38a@nixpkgs.nixlore.dev>
References: <257155@nixpkgs.nixlore.dev> <257155.patch.0bea9ca8e38a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257155#discussion_r1376709169
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
> @@ -433,7 +433,7 @@ https://github.com/lvimuser/lsp-inlayhints.nvim/,HEAD,
>  https://github.com/Issafalcon/lsp-overloads.nvim/,main,
>  https://github.com/ahmedkhalf/lsp-rooter.nvim/,,
>  https://github.com/nvim-lua/lsp-status.nvim/,,
> -https://github.com/VonHeikemen/lsp-zero.nvim/,main,
> +https://github.com/VonHeikemen/lsp-zero.nvim/,HEAD,

```suggestion
https://github.com/VonHeikemen/lsp-zero.nvim/,v3.x,
```
`v3.x` is the default branch of the repository. Though I think HEAD will simply point to the latest commit of the default branch anyhow.
