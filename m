From: "usmcamp0811" <usmcamp0811@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Vim plugins
Date: Tue, 15 Aug 2023 01:46:12 +0000
Message-ID: <248762.rc1294112309@nixpkgs.nixlore.dev>
In-Reply-To: <248762.rc1292796636@nixpkgs.nixlore.dev>
References: <248762@nixpkgs.nixlore.dev> <248762.rc1292796636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248762#discussion_r1294112309
X-GitHub-Login: usmcamp0811
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -960,6 +960,34 @@ self: super: {
> [...]
> +    in
> +    {
> +      dependencies = with self; [ plenary-nvim ];
> +      postInstall = ''
> +        mkdir -p $out/target/debug
> +        ln -s ${vim-graphical-preview-rust}/{bin,lib}/* $out/target/debug
> +      '';
> +    });

Sorry, I'm still learning Nix things. I'm going to remove that plugin for now till I get some more time to figure things out better. 

I think I squashed everything down correctly this time maybe.. 

Thank you
