From: "hugolgst" <hugolgst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vim-git: init at 2020-07-13
Date: Sat, 02 Jan 2021 11:36:04 +0000
Message-ID: <108205.rc550873061@nixpkgs.nixlore.dev>
In-Reply-To: <108205.r560632316@nixpkgs.nixlore.dev>
References: <108205@nixpkgs.nixlore.dev> <108205.r560632316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108205#discussion_r550873061
X-GitHub-Login: hugolgst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -644,7 +644,7 @@ self: super: {
>            libiconv
>          ];
>  
> -        cargoSha256 = "QUi3GyAsakAtDQkiVA7ez05s5CixqsVSp92svYmcWdQ=";

```
hash mismatch in fixed-output derivation '/nix/store/wr6pmkd1abh2ysc8hx33jyjniwcbd6s2-maple-vendor.tar.gz':
  wanted: sha256:0000000000000000000000000000000000000000000000000000
  got:    sha256:1738hvqzwr4h1bigsqffc6alkzvir8s6f7mr0xyp21qbf5qkxmq2
```
