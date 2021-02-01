From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.sql-nvim: Set a default libsqlite3.so
Date: Mon, 01 Feb 2021 11:20:51 +0000
Message-ID: <111414.rc567747960@nixpkgs.nixlore.dev>
In-Reply-To: <111414.rc567430194@nixpkgs.nixlore.dev>
References: <111414@nixpkgs.nixlore.dev> <111414.rc567430194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111414#discussion_r567747960
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -287,8 +287,11 @@ self: super: {
>    });
>  
>    sql-nvim = super.sql-nvim.overrideAttrs(old: {
> -    buildInputs = [ sqlite ];
> -  });
> +    preFixup = ''

@SuperSandro2000 thanks for clarifying it, I just updated it, I'll keep that in mind for future derivations
